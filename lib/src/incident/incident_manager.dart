import 'dart:async';
import 'dart:io';

import '../collectors/app_info_collector.dart';
import '../collectors/device_info_collector.dart';
import '../collectors/network_info_collector.dart';
import '../config/diagnostic_config.dart';
import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';
import '../database/repositories/diagnostic_event_repository.dart';
import '../database/repositories/diagnostic_incident_repository.dart';
import '../database/repositories/diagnostic_telemetry_repository.dart';
import '../models/capture_event.dart';
import '../models/diagnostic_event.dart';
import '../models/diagnostic_incident.dart';
import '../models/recording_event_model.dart';
import '../security/data_redactor.dart';
import '../upload/bundle_compressor.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/timestamp_utils.dart';
import 'event_buffer.dart';
import 'incident_builder.dart';
import 'incident_correlator.dart';

/// Callback invoked when an incident's ZIP bundle is ready to be queued for
/// upload.
typedef IncidentBundleReadyCallback =
    Future<void> Function(DiagnosticIncident incident);

/// Coordinates rolling event association, screenshot/recording incident
/// lifecycle, merging, interruption recovery, and ZIP bundle generation.
class IncidentManager {
  /// Creates an [IncidentManager].
  IncidentManager({
    required DiagnosticConfig config,
    required EventBuffer eventBuffer,
    required DiagnosticEventRepository eventRepository,
    required DiagnosticTelemetryRepository telemetryRepository,
    required DiagnosticIncidentRepository incidentRepository,
    required DeviceInfoCollector deviceInfoCollector,
    required NetworkInfoCollector networkInfoCollector,
    required AppInfoCollector appInfoCollector,
    required BundleCompressor bundleCompressor,
    required Directory bundleDirectory,
    required DiagnosticIdGenerator idGenerator,
    required DiagnosticLogger logger,
    required String? Function() sessionIdProvider,
    required String? Function() routeProvider,
    required String? Function() userIdProvider,
    required String? Function() installationIdProvider,
    IncidentBundleReadyCallback? onBundleReady,
    IncidentCorrelator? correlator,
  }) : _config = config,
       _eventBuffer = eventBuffer,
       _eventRepository = eventRepository,
       _telemetryRepository = telemetryRepository,
       _incidentRepository = incidentRepository,
       _deviceInfoCollector = deviceInfoCollector,
       _networkInfoCollector = networkInfoCollector,
       _appInfoCollector = appInfoCollector,
       _bundleCompressor = bundleCompressor,
       _bundleDirectory = bundleDirectory,
       _idGenerator = idGenerator,
       _logger = logger,
       _sessionIdProvider = sessionIdProvider,
       _routeProvider = routeProvider,
       _userIdProvider = userIdProvider,
       _installationIdProvider = installationIdProvider,
       _onBundleReady = onBundleReady,
       _correlator = correlator ?? const IncidentCorrelator(),
       _incidentBuilder = IncidentBuilder(incidentRepository);

  DiagnosticConfig _config;
  final EventBuffer _eventBuffer;
  final DiagnosticEventRepository _eventRepository;
  final DiagnosticTelemetryRepository _telemetryRepository;
  final DiagnosticIncidentRepository _incidentRepository;
  final DeviceInfoCollector _deviceInfoCollector;
  final NetworkInfoCollector _networkInfoCollector;
  final AppInfoCollector _appInfoCollector;
  final BundleCompressor _bundleCompressor;
  final Directory _bundleDirectory;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;
  final String? Function() _sessionIdProvider;
  final String? Function() _routeProvider;
  final String? Function() _userIdProvider;
  final String? Function() _installationIdProvider;
  final IncidentBundleReadyCallback? _onBundleReady;
  final IncidentCorrelator _correlator;
  final IncidentBuilder _incidentBuilder;

  final Map<String, DiagnosticIncident> _openIncidents =
      <String, DiagnosticIncident>{};
  final Map<String, Timer> _finalizationTimers = <String, Timer>{};
  final Set<String> _finalizingIds = <String>{};

  String? _activeRecordingSessionId;
  String? _activeRecordingIncidentId;
  DateTime? _activeRecordingStartedAt;
  Timer? _maxRecordingTimer;
  bool _isDisposed = false;

  /// Updates configuration dynamically at runtime.
  void updateConfig(DiagnosticConfig config) {
    _config = config;
  }

  /// Whether a screen recording session is currently active.
  bool get isRecordingActive => _activeRecordingSessionId != null;

  /// Recovers any incidents left in `collecting`, `finalized`, or un-queued
  /// `bundleReady` state from an interrupted previous process launch and
  /// completes bundling and queuing safely.
  Future<void> recoverInterruptedIncidents() async {
    try {
      final interrupted = await _incidentRepository.getInterruptedIncidents();
      for (final incident in interrupted) {
        if (_openIncidents.containsKey(incident.incidentId) ||
            _finalizingIds.contains(incident.incidentId)) {
          continue;
        }
        if (incident.status == IncidentLifecycleStatus.bundleReady &&
            incident.bundlePath != null &&
            await File(incident.bundlePath!).exists()) {
          if (_onBundleReady != null) {
            await _onBundleReady(incident);
          }
          continue;
        }
        if (incident.status == IncidentLifecycleStatus.collecting &&
            incident.triggerType == IncidentTriggerType.screenRecording) {
          final interruptedEvent = RecordingEventModel(
            recordingEventId: _idGenerator.generatePrefixedId('rec'),
            recordingSessionId: incident.correlationId ?? incident.incidentId,
            sessionId: incident.sessionId,
            eventType: RecordingEventType.interrupted,
            timestamp: TimestampUtils.nowUtc(),
            platform: Platform.operatingSystem,
            incidentId: incident.incidentId,
            detectionMethod: 'SessionRecovery',
          );
          await _telemetryRepository.insertRecordingEvent(interruptedEvent);
        }
        final clampedEnd = TimestampUtils.nowUtc().isBefore(incident.windowEnd)
            ? TimestampUtils.nowUtc()
            : incident.windowEnd;
        final recovered = incident.copyWith(
          windowEnd: clampedEnd,
          status: IncidentLifecycleStatus.collecting,
        );
        await _incidentRepository.upsertIncident(recovered);
        _openIncidents[recovered.incidentId] = recovered;
        await finalizeIncident(recovered.incidentId);
      }
    } catch (error) {
      _logger.warning(
        'IncidentManager',
        'Failed to recover interrupted incidents.',
        error: error,
      );
    }
  }

  /// Handles a native screenshot capture signal, creating or merging an
  /// incident and emitting a structured `SCREENSHOT_DETECTED` event.
  Future<DiagnosticEvent?> handleScreenshotTrigger(
    NativeCaptureEvent capture,
  ) async {
    if (_isDisposed ||
        !_config.diagnosticsEnabled ||
        !_config.hasUserConsent ||
        !_config.enableScreenshotDetection) {
      return null;
    }

    final sessionId = _sessionIdProvider() ?? 'unknown_session';
    final route = _routeProvider();
    final incident = await _openOrMergeIncident(
      triggerType: IncidentTriggerType.screenshot,
      triggerAt: capture.timestamp,
      sessionId: sessionId,
      route: route,
      metadata: <String, dynamic>{
        'platform': capture.platform,
        if (capture.detectionMethod != null)
          'detection_method': capture.detectionMethod,
        if (capture.osVersion != null) 'os_version': capture.osVersion,
        ...capture.metadata,
      },
      scheduleFinalization: true,
    );

    final event = DiagnosticEvent(
      eventId: _idGenerator.generateEventId(),
      sessionId: sessionId,
      eventType: DiagnosticEventTypes.screenshotDetected,
      timestamp: capture.timestamp,
      platform: capture.platform,
      route: route,
      isRecording: isRecordingActive,
      incidentCorrelationId: incident.correlationId ?? incident.incidentId,
      attributes: <String, dynamic>{
        'incident_id': incident.incidentId,
        'detection_method': ?capture.detectionMethod,
        'os_version': ?capture.osVersion,
      },
    );

    _eventBuffer.add(event);
    await _eventBuffer.flush();
    await _eventRepository.linkEventToIncident(
      incidentId: incident.incidentId,
      eventId: event.eventId,
    );
    return event;
  }

  /// Handles a screen recording start signal.
  Future<RecordingEventModel?> handleRecordingStarted(
    NativeCaptureEvent capture,
  ) async {
    if (_isDisposed ||
        !_config.diagnosticsEnabled ||
        !_config.hasUserConsent ||
        !_config.enableScreenRecordingDetection) {
      return null;
    }

    if (_activeRecordingSessionId != null) {
      _logger.debug(
        'IncidentManager',
        'Ignored duplicate SCREEN_RECORDING_STARTED while recording is active.',
      );
      return null;
    }

    final sessionId = _sessionIdProvider() ?? 'unknown_session';
    final route = _routeProvider();
    final recordingSessionId = _idGenerator.generatePrefixedId('recses');

    final incident = await _openOrMergeIncident(
      triggerType: IncidentTriggerType.screenRecording,
      triggerAt: capture.timestamp,
      sessionId: sessionId,
      route: route,
      correlationIdOverride: recordingSessionId,
      customWindowEnd: capture.timestamp.add(
        Duration(seconds: _config.maxRecordingWindowSeconds),
      ),
      metadata: <String, dynamic>{
        'platform': capture.platform,
        'recording_session_id': recordingSessionId,
        if (capture.detectionMethod != null)
          'detection_method': capture.detectionMethod,
      },
      scheduleFinalization: false,
    );

    _activeRecordingSessionId = recordingSessionId;
    _activeRecordingIncidentId = incident.incidentId;
    _activeRecordingStartedAt = capture.timestamp;

    _maxRecordingTimer?.cancel();
    _maxRecordingTimer = Timer(
      Duration(seconds: _config.maxRecordingWindowSeconds),
      () {
        unawaited(_finalizeActiveRecordingOnTimeout());
      },
    );

    final recEvent = RecordingEventModel(
      recordingEventId: _idGenerator.generatePrefixedId('rec'),
      recordingSessionId: recordingSessionId,
      sessionId: sessionId,
      eventType: RecordingEventType.started,
      timestamp: capture.timestamp,
      platform: capture.platform,
      route: route,
      incidentId: incident.incidentId,
      detectionMethod: capture.detectionMethod,
      metadata: capture.metadata,
    );
    await _telemetryRepository.insertRecordingEvent(recEvent);

    final diagEvent = DiagnosticEvent(
      eventId: _idGenerator.generateEventId(),
      sessionId: sessionId,
      eventType: DiagnosticEventTypes.screenRecordingStarted,
      timestamp: capture.timestamp,
      platform: capture.platform,
      route: route,
      isRecording: true,
      incidentCorrelationId: incident.correlationId ?? incident.incidentId,
      attributes: <String, dynamic>{
        'incident_id': incident.incidentId,
        'recording_session_id': recordingSessionId,
        if (capture.detectionMethod != null)
          'detection_method': capture.detectionMethod,
      },
    );
    _eventBuffer.add(diagEvent);
    await _eventBuffer.flush();
    await _eventRepository.linkEventToIncident(
      incidentId: incident.incidentId,
      eventId: diagEvent.eventId,
    );

    return recEvent;
  }

  /// Handles a screen recording stop signal and schedules incident finalization.
  Future<RecordingEventModel?> handleRecordingStopped(
    NativeCaptureEvent capture,
  ) async {
    if (_isDisposed) {
      return null;
    }

    _maxRecordingTimer?.cancel();
    _maxRecordingTimer = null;

    final sessionId = _sessionIdProvider() ?? 'unknown_session';
    final route = _routeProvider();
    final recordingSessionId =
        _activeRecordingSessionId ?? _idGenerator.generatePrefixedId('recses');
    final incidentId = _activeRecordingIncidentId;
    final startedAt = _activeRecordingStartedAt;
    final durationSeconds = startedAt != null
        ? capture.timestamp.difference(startedAt).inSeconds.clamp(0, 86400)
        : null;

    _activeRecordingSessionId = null;
    _activeRecordingIncidentId = null;
    _activeRecordingStartedAt = null;

    final recEvent = RecordingEventModel(
      recordingEventId: _idGenerator.generatePrefixedId('rec'),
      recordingSessionId: recordingSessionId,
      sessionId: sessionId,
      eventType: RecordingEventType.stopped,
      timestamp: capture.timestamp,
      platform: capture.platform,
      route: route,
      incidentId: incidentId,
      durationSeconds: durationSeconds,
      detectionMethod: capture.detectionMethod,
      metadata: capture.metadata,
    );
    await _telemetryRepository.insertRecordingEvent(recEvent);

    final diagEvent = DiagnosticEvent(
      eventId: _idGenerator.generateEventId(),
      sessionId: sessionId,
      eventType: DiagnosticEventTypes.screenRecordingStopped,
      timestamp: capture.timestamp,
      platform: capture.platform,
      route: route,
      isRecording: false,
      incidentCorrelationId: recordingSessionId,
      attributes: <String, dynamic>{
        'incident_id': ?incidentId,
        'recording_session_id': recordingSessionId,
        'duration_seconds': ?durationSeconds,
      },
    );
    _eventBuffer.add(diagEvent);
    await _eventBuffer.flush();

    if (incidentId != null) {
      await _eventRepository.linkEventToIncident(
        incidentId: incidentId,
        eventId: diagEvent.eventId,
      );
      final existing =
          _openIncidents[incidentId] ??
          await _incidentRepository.getIncident(incidentId);
      if (existing != null &&
          existing.status == IncidentLifecycleStatus.collecting) {
        final nextEnd = capture.timestamp.add(
          Duration(seconds: _config.postEventSeconds),
        );
        final updated = existing.copyWith(windowEnd: nextEnd);
        _openIncidents[incidentId] = updated;
        await _incidentRepository.upsertIncident(updated);
        _scheduleFinalization(incidentId, nextEnd);
      }
    }

    return recEvent;
  }

  /// Manually opens an incident (e.g. via SDK public API) and finalizes it
  /// either immediately or after `postEventSeconds`.
  Future<DiagnosticIncident> triggerManualIncident({
    IncidentTriggerType triggerType = IncidentTriggerType.manual,
    Map<String, dynamic> metadata = const <String, dynamic>{},
    bool finalizeImmediately = false,
  }) async {
    final now = TimestampUtils.nowUtc();
    final sessionId = _sessionIdProvider() ?? 'unknown_session';
    final route = _routeProvider();

    final incident = await _openOrMergeIncident(
      triggerType: triggerType,
      triggerAt: now,
      sessionId: sessionId,
      route: route,
      customWindowEnd: finalizeImmediately ? now : null,
      metadata: metadata,
      scheduleFinalization: !finalizeImmediately,
    );

    if (finalizeImmediately) {
      return await finalizeIncident(incident.incidentId) ?? incident;
    }
    return incident;
  }

  /// Finalizes [incidentId], builds its ZIP bundle, and invokes upload queuing.
  Future<DiagnosticIncident?> finalizeIncident(String incidentId) async {
    if (_isDisposed || _finalizingIds.contains(incidentId)) {
      return _incidentRepository.getIncident(incidentId);
    }
    _finalizingIds.add(incidentId);
    _finalizationTimers.remove(incidentId)?.cancel();

    try {
      await _eventBuffer.flush();

      var incident =
          _openIncidents.remove(incidentId) ??
          await _incidentRepository.getIncident(incidentId);
      if (incident == null) {
        return null;
      }

      if (incident.status != IncidentLifecycleStatus.collecting &&
          incident.bundlePath != null &&
          await File(incident.bundlePath!).exists()) {
        return incident;
      }

      await _eventRepository.linkEventsInWindow(
        incidentId: incident.incidentId,
        windowStart: incident.windowStart,
        windowEnd: incident.windowEnd,
      );

      incident = incident.copyWith(status: IncidentLifecycleStatus.finalized);
      await _incidentRepository.upsertIncident(incident);

      final details = await _incidentBuilder.buildFromIncident(incident);
      if (details == null) {
        return incident;
      }

      final appInfo = await _appInfoCollector.collect();
      final compressed = await _bundleCompressor.createBundle(
        details: details,
        outputDirectory: _bundleDirectory,
        maxBundleSizeBytes: _config.maxBundleSizeBytes,
        appName: appInfo.appName,
        appVersion: appInfo.version,
        buildNumber: appInfo.buildNumber,
        packageIdentifier: appInfo.packageName,
        userId: _userIdProvider(),
        installationId: _installationIdProvider(),
      );

      final readyIncident = incident.copyWith(
        status: IncidentLifecycleStatus.bundleReady,
        bundlePath: compressed.bundleFile.path,
        bundleChecksumSha256: compressed.checksumSha256,
        bundleSizeBytes: compressed.sizeBytes,
      );
      await _incidentRepository.upsertIncident(readyIncident);

      if (_onBundleReady != null) {
        await _onBundleReady(readyIncident);
      }
      return await _incidentRepository.getIncident(incidentId) ?? readyIncident;
    } catch (error, stack) {
      _logger.error(
        'IncidentManager',
        'Failed to finalize incident $incidentId.',
        error: error,
        stackTrace: stack,
      );
      final existing = await _incidentRepository.getIncident(incidentId);
      if (existing != null) {
        final failed = existing.copyWith(
          status: IncidentLifecycleStatus.failed,
          lastUploadError: DataRedactor().redactText(error.toString()),
        );
        await _incidentRepository.upsertIncident(failed);
        return failed;
      }
      return null;
    } finally {
      _finalizingIds.remove(incidentId);
    }
  }

  Future<void> _finalizeActiveRecordingOnTimeout() async {
    final recId = _activeRecordingSessionId;
    final incId = _activeRecordingIncidentId;
    if (recId == null || incId == null) {
      return;
    }
    final now = TimestampUtils.nowUtc();
    await handleRecordingStopped(
      NativeCaptureEvent(
        kind: NativeCaptureEventKind.recordingStopped,
        timestamp: now,
        platform: Platform.operatingSystem,
        detectionMethod: 'MaxRecordingWindowTimeout',
      ),
    );
  }

  Future<DiagnosticIncident> _openOrMergeIncident({
    required IncidentTriggerType triggerType,
    required DateTime triggerAt,
    required String sessionId,
    required String? route,
    String? correlationIdOverride,
    DateTime? customWindowEnd,
    Map<String, dynamic> metadata = const <String, dynamic>{},
    required bool scheduleFinalization,
  }) async {
    await _eventBuffer.flush();

    final decision = _correlator.evaluate(
      openIncidents: _openIncidents.values.toList(growable: false),
      triggerType: triggerType,
      triggerAt: triggerAt,
      mergeWindowSeconds: _config.mergeWindowSeconds,
      activeRecordingIncidentId: _activeRecordingIncidentId,
    );

    final proposedEnd =
        customWindowEnd ??
        triggerAt.add(Duration(seconds: _config.postEventSeconds));

    if (decision.shouldMerge && decision.targetIncident != null) {
      final target = decision.targetIncident!;
      final extendedEnd = proposedEnd.isAfter(target.windowEnd)
          ? proposedEnd
          : target.windowEnd;
      final merged = target.copyWith(
        windowEnd: extendedEnd,
        mergedTriggerCount: target.mergedTriggerCount + 1,
        metadata: <String, dynamic>{
          ...target.metadata,
          if (metadata.isNotEmpty) 'last_merged_trigger': metadata,
        },
      );
      _openIncidents[merged.incidentId] = merged;
      await _incidentRepository.upsertIncident(merged);

      if (scheduleFinalization &&
          merged.incidentId != _activeRecordingIncidentId) {
        _scheduleFinalization(merged.incidentId, merged.windowEnd);
      }
      return merged;
    }

    final incidentId = _idGenerator.generateIncidentId();
    final correlationId =
        correlationIdOverride ?? _idGenerator.generatePrefixedId('corr');
    final windowStart = triggerAt.subtract(
      Duration(seconds: _config.preEventSeconds),
    );

    // Capture device and network snapshots asynchronously when incident opens.
    final deviceSnapshot = await _deviceInfoCollector.collect(
      collectDeviceName: _config.collectDeviceName,
    );
    await _telemetryRepository.saveDeviceSnapshot(deviceSnapshot);

    final networkSnapshot = await _networkInfoCollector.captureSnapshot(
      sessionId: sessionId,
    );
    await _telemetryRepository.insertNetworkLog(networkSnapshot);

    final incident = DiagnosticIncident(
      incidentId: incidentId,
      sessionId: sessionId,
      applicationId: _config.applicationId,
      triggerType: triggerType,
      triggerTimestamp: triggerAt,
      windowStart: windowStart,
      windowEnd: proposedEnd,
      status: IncidentLifecycleStatus.collecting,
      uploadStatus: IncidentUploadStatus.pending,
      correlationId: correlationId,
      route: route,
      deviceSnapshotId: deviceSnapshot.snapshotId,
      networkSnapshotId: networkSnapshot.logId,
      metadata: metadata,
    );

    await _incidentRepository.upsertIncident(incident);
    await _eventRepository.linkEventsInWindow(
      incidentId: incident.incidentId,
      windowStart: incident.windowStart,
      windowEnd: triggerAt,
    );

    _openIncidents[incident.incidentId] = incident;
    if (scheduleFinalization) {
      _scheduleFinalization(incident.incidentId, incident.windowEnd);
    }
    return incident;
  }

  void _scheduleFinalization(String incidentId, DateTime windowEnd) {
    _finalizationTimers.remove(incidentId)?.cancel();
    final delay = windowEnd.difference(TimestampUtils.nowUtc());
    if (delay <= Duration.zero) {
      unawaited(finalizeIncident(incidentId));
      return;
    }
    _finalizationTimers[incidentId] = Timer(delay, () {
      _finalizationTimers.remove(incidentId);
      unawaited(finalizeIncident(incidentId));
    });
  }

  /// Finalizes active timers cleanly on SDK shutdown.
  Future<void> dispose() async {
    _isDisposed = true;
    _maxRecordingTimer?.cancel();
    _maxRecordingTimer = null;
    for (final timer in _finalizationTimers.values) {
      timer.cancel();
    }
    _finalizationTimers.clear();
    _openIncidents.clear();
  }
}
