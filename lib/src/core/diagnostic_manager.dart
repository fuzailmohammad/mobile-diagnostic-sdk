import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

import '../collectors/app_info_collector.dart';
import '../collectors/device_info_collector.dart';
import '../collectors/error_collector.dart';
import '../collectors/lifecycle_collector.dart';
import '../collectors/navigation_collector.dart';
import '../collectors/network_info_collector.dart';
import '../collectors/webview_diagnostic_reporter.dart';
import '../config/diagnostic_config.dart';
import '../config/diagnostic_config_validator.dart';
import '../config/diagnostic_remote_config.dart';
import '../database/diagnostic_database.dart';
import '../database/repositories/diagnostic_event_repository.dart';
import '../database/repositories/diagnostic_incident_repository.dart';
import '../database/repositories/diagnostic_session_repository.dart';
import '../database/repositories/diagnostic_telemetry_repository.dart';
import '../database/repositories/upload_queue_repository.dart';
import '../detectors/capture_detection_platform.dart';
import '../detectors/screen_recording_detector.dart';
import '../detectors/screenshot_detector.dart';
import '../incident/event_buffer.dart';
import '../incident/incident_manager.dart';
import '../interceptors/diagnostic_dio_interceptor.dart';
import '../models/api_log_model.dart';
import '../models/capture_event.dart';
import '../models/database_health_report.dart';
import '../models/device_info_model.dart';
import '../models/diagnostic_event.dart';
import '../models/diagnostic_incident.dart';
import '../models/diagnostic_session.dart';
import '../models/error_log_model.dart';
import '../models/incident_bundle_details.dart';
import '../models/network_info_model.dart';
import '../models/recording_event_model.dart';
import '../models/upload_result.dart';
import '../security/data_redactor.dart';
import '../security/secure_storage_manager.dart';
import '../security/sensitive_field_detector.dart';
import '../upload/bundle_compressor.dart';
import '../upload/diagnostic_upload_service.dart';
import '../upload/upload_queue_manager.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/timestamp_utils.dart';
import 'diagnostic_constants.dart';
import 'diagnostic_initializer.dart';
import 'diagnostic_lifecycle.dart';
import 'diagnostic_logger.dart';

/// Internal orchestrator wiring collectors, native capture detectors,
/// Drift database persistence, incident bundling, and automatic uploads.
class DiagnosticManager {
  /// Creates a [DiagnosticManager].
  DiagnosticManager({
    CaptureDetectionPlatform? platform,
    SecureStorageManager? secureStorage,
    DiagnosticIdGenerator? idGenerator,
    DiagnosticLogger? logger,
  }) : _platform = platform ?? CaptureDetectionPlatform.instance,
       _secureStorage = secureStorage,
       _idGenerator = idGenerator ?? DiagnosticIdGenerator(),
       _logger = logger ?? DiagnosticLogger();

  final CaptureDetectionPlatform _platform;
  final SecureStorageManager? _secureStorage;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;

  late DiagnosticConfig _baseConfig;
  late DiagnosticConfig _effectiveConfig;

  DiagnosticDatabase? _database;
  bool _ownsDatabase = true;

  late SecureStorageManager _activeSecureStorage;
  late DiagnosticInitializer _initializer;
  late DiagnosticSessionRepository _sessionRepo;
  late DiagnosticEventRepository _eventRepo;
  late DiagnosticTelemetryRepository _telemetryRepo;
  late DiagnosticIncidentRepository _incidentRepo;
  late UploadQueueRepository _uploadQueueRepo;

  late AppInfoCollector _appInfoCollector;
  late DeviceInfoCollector _deviceInfoCollector;
  late NetworkInfoCollector _networkCollector;
  late LifecycleCollector _lifecycleCollector;
  late NavigationCollector _navigationCollector;
  late ErrorCollector _errorCollector;
  late ScreenshotDetector _screenshotDetector;
  late ScreenRecordingDetector _recordingDetector;
  late WebViewDiagnosticReporter _webViewReporter;
  late DiagnosticLifecycle _lifecycle;
  late EventBuffer _eventBuffer;
  late IncidentManager _incidentManager;
  late DiagnosticUploadService _uploadService;
  late UploadQueueManager _uploadQueueManager;
  late DataRedactor _redactor;

  final List<DiagnosticDioInterceptor> _attachedInterceptors =
      <DiagnosticDioInterceptor>[];

  final StreamController<DiagnosticEvent> _screenshotEventController =
      StreamController<DiagnosticEvent>.broadcast();
  final StreamController<RecordingEventModel> _recordingEventController =
      StreamController<RecordingEventModel>.broadcast();
  final StreamController<UploadResult> _uploadStatusController =
      StreamController<UploadResult>.broadcast();
  final StreamController<NetworkInfoModel> _networkEventController =
      StreamController<NetworkInfoModel>.broadcast();

  StreamSubscription<NativeCaptureEvent>? _screenshotSub;
  StreamSubscription<NativeCaptureEvent>? _recordingSub;
  StreamSubscription<NetworkInfoModel>? _networkSub;
  StreamSubscription<UploadResult>? _uploadSub;

  Timer? _retentionTimer;
  String? _installationId;
  bool _isInitialized = false;
  Future<void>? _initializingFuture;

  /// Whether the SDK is currently initialized and active.
  bool get isInitialized => _isInitialized;

  /// Current effective [DiagnosticConfig] after applying any remote config.
  DiagnosticConfig get config => _effectiveConfig;

  /// Active diagnostic session, if initialized.
  DiagnosticSession? get currentSession =>
      _isInitialized ? _lifecycle.currentSession : null;

  /// Whether screen recording is currently active.
  bool get isScreenRecordingActive =>
      _isInitialized && _recordingDetector.isRecording;

  /// Recent internal SDK diagnostic log entries.
  List<DiagnosticLogEntry> get internalLogs => _logger.recentEntries;

  /// Stream of structured `SCREENSHOT_DETECTED` events.
  Stream<DiagnosticEvent> get onScreenshotDetected =>
      _screenshotEventController.stream;

  /// Stream of screen recording start/stop/interrupted events.
  Stream<RecordingEventModel> get onRecordingChanged =>
      _recordingEventController.stream;

  /// Stream of upload status updates.
  Stream<UploadResult> get onUploadStatusChanged =>
      _uploadStatusController.stream;

  /// Stream of network connectivity and reachability updates.
  Stream<NetworkInfoModel> get onNetworkChanged =>
      _networkEventController.stream;

  /// Optional WebView diagnostic reporter interface.
  WebViewDiagnosticReporter get webViewReporter {
    _assertInitialized();
    return _webViewReporter;
  }

  /// Initializes the diagnostic SDK idempotently.
  Future<void> initialize(
    DiagnosticConfig config, {
    DiagnosticDatabase? databaseOverride,
    Directory? storageDirectoryOverride,
    Dio? uploadDioOverride,
    NetworkInfoCollector? networkCollectorOverride,
  }) async {
    DiagnosticConfigValidator.assertValid(config);

    if (_isInitialized) {
      await updateConfig(config);
      return;
    }
    if (_initializingFuture != null) {
      await _initializingFuture;
      return;
    }

    final completer = Completer<void>();
    _initializingFuture = completer.future;

    try {
      _baseConfig = config;
      _effectiveConfig = config;
      _logger.minimumLevel = config.logLevel;
      _logger.enableConsoleOutput = config.enableConsoleLogs;

      _activeSecureStorage =
          _secureStorage ?? SecureStorageManager(logger: _logger);
      _installationId = await _activeSecureStorage.getOrCreateInstallationId();

      _initializer = DiagnosticInitializer(logger: _logger);
      final storageDir = await _initializer.resolveStorageDirectory(
        overrideDirectory: storageDirectoryOverride,
      );
      final bundleDir = await _initializer.resolveBundleDirectory(storageDir);

      _ownsDatabase = databaseOverride == null;
      _database = await _initializer.openDatabase(
        config: config,
        secureStorage: _activeSecureStorage,
        storageDirectory: storageDir,
        databaseOverride: databaseOverride,
      );

      final db = _database!;
      _sessionRepo = DiagnosticSessionRepository(db);
      _eventRepo = DiagnosticEventRepository(db);
      _telemetryRepo = DiagnosticTelemetryRepository(db);
      _incidentRepo = DiagnosticIncidentRepository(
        db,
        _eventRepo,
        _telemetryRepo,
      );
      _uploadQueueRepo = UploadQueueRepository(db);

      _effectiveConfig = await _initializer.resolveEffectiveConfig(
        base: config,
        secureStorage: _activeSecureStorage,
        configRepository: _uploadQueueRepo,
        httpClient: uploadDioOverride,
      );

      _rebuildRedactor(_effectiveConfig);

      _appInfoCollector = AppInfoCollector(logger: _logger);
      _deviceInfoCollector = DeviceInfoCollector(
        appInfoCollector: _appInfoCollector,
        platform: _platform,
        secureStorage: _activeSecureStorage,
        idGenerator: _idGenerator,
        logger: _logger,
      );
      _networkCollector =
          networkCollectorOverride ??
          NetworkInfoCollector(
            idGenerator: _idGenerator,
            logger: _logger,
            reachabilityProbeHost: _effectiveConfig.reachabilityProbeHost,
            enableReachabilityProbe: _effectiveConfig.enableReachabilityProbe,
          );

      _lifecycle = DiagnosticLifecycle(
        sessionRepository: _sessionRepo,
        secureStorage: _activeSecureStorage,
        appInfoCollector: _appInfoCollector,
        idGenerator: _idGenerator,
        logger: _logger,
      );

      final session = await _lifecycle.startSession(
        applicationId: _effectiveConfig.applicationId,
        platform: Platform.operatingSystem,
      );

      _navigationCollector = NavigationCollector(
        onTransition: ({required transitionType, currentRoute, previousRoute}) {
          if (!_canCollect || !_effectiveConfig.enableNavigationTracking) {
            return;
          }
          _enqueueEvent(
            DiagnosticEvent(
              eventId: _idGenerator.generateEventId(),
              sessionId: _currentSessionId(),
              eventType: DiagnosticEventTypes.navigationTransition,
              timestamp: TimestampUtils.nowUtc(),
              platform: Platform.operatingSystem,
              route: currentRoute,
              isRecording: _recordingDetector.isRecording,
              attributes: <String, dynamic>{
                'transition_type': transitionType,
                'to_route': ?currentRoute,
                'from_route': ?previousRoute,
              },
            ),
          );
        },
      );

      _eventBuffer = EventBuffer(
        onFlushBatch: (events) async {
          await _eventRepo.insertEventsBatch(events);
        },
        logger: _logger,
      );

      _uploadService = DiagnosticUploadService(
        config: _effectiveConfig,
        dio: uploadDioOverride,
        logger: _logger,
      );

      _uploadQueueManager = UploadQueueManager(
        config: _effectiveConfig,
        queueRepository: _uploadQueueRepo,
        incidentRepository: _incidentRepo,
        uploadService: _uploadService,
        networkCollector: _networkCollector,
        idGenerator: _idGenerator,
        logger: _logger,
      );

      _uploadSub = _uploadQueueManager.onUploadStatusChanged.listen((result) {
        if (!_uploadStatusController.isClosed) {
          _uploadStatusController.add(result);
        }
      });

      _incidentManager = IncidentManager(
        config: _effectiveConfig,
        eventBuffer: _eventBuffer,
        eventRepository: _eventRepo,
        telemetryRepository: _telemetryRepo,
        incidentRepository: _incidentRepo,
        deviceInfoCollector: _deviceInfoCollector,
        networkInfoCollector: _networkCollector,
        appInfoCollector: _appInfoCollector,
        bundleCompressor: BundleCompressor(logger: _logger),
        bundleDirectory: bundleDir,
        idGenerator: _idGenerator,
        logger: _logger,
        sessionIdProvider: _currentSessionId,
        routeProvider: () => _navigationCollector.currentRoute,
        userIdProvider: () => _lifecycle.userId,
        installationIdProvider: () => _installationId,
        onBundleReady: (incident) async {
          await _uploadQueueManager.enqueueIncident(
            incident,
            processImmediately: _effectiveConfig.automaticUpload,
          );
        },
      );

      _webViewReporter = WebViewDiagnosticReporter(
        onEvent: (event) {
          if (_canCollect) {
            _enqueueEvent(event);
          }
        },
        redactor: _redactor,
        idGenerator: _idGenerator,
        sessionIdProvider: _currentSessionId,
        routeProvider: () => _navigationCollector.currentRoute,
        isRecordingProvider: () => _recordingDetector.isRecording,
        platformName: Platform.operatingSystem,
      );

      _errorCollector = ErrorCollector(
        onErrorCaptured: (errorLog) {
          if (!_canCollect || !_effectiveConfig.enableErrorTracking) {
            return;
          }
          unawaited(_persistErrorAndEvent(errorLog));
        },
        redactor: _redactor,
        idGenerator: _idGenerator,
        logger: _logger,
        sessionIdProvider: _currentSessionId,
        routeProvider: () => _navigationCollector.currentRoute,
        maxStackTraceLength: _effectiveConfig.maxStackTraceLength,
      );

      _lifecycleCollector = LifecycleCollector(
        onLifecycleEvent: (eventType, attributes) {
          if (!_canCollect) return;
          _enqueueEvent(
            DiagnosticEvent(
              eventId: _idGenerator.generateEventId(),
              sessionId: _currentSessionId(),
              eventType: eventType,
              timestamp: TimestampUtils.nowUtc(),
              platform: Platform.operatingSystem,
              route: _navigationCollector.currentRoute,
              isRecording: _recordingDetector.isRecording,
              attributes: attributes,
            ),
          );
        },
        logger: _logger,
      );

      _screenshotDetector = ScreenshotDetector(
        platform: _platform,
        logger: _logger,
      );
      _recordingDetector = ScreenRecordingDetector(
        platform: _platform,
        logger: _logger,
      );

      _networkSub = _networkCollector.onNetworkChanged.listen((info) {
        if (!_networkEventController.isClosed) {
          _networkEventController.add(info);
        }
        if (_canCollect && _effectiveConfig.enableNetworkMonitoring) {
          unawaited(_persistNetworkLogAndEvent(info));
        }
      });

      _screenshotSub = _screenshotDetector.onScreenshot.listen((captureEvent) {
        unawaited(_onNativeScreenshot(captureEvent));
      });
      _recordingSub = _recordingDetector.onRecordingChanged.listen((
        captureEvent,
      ) {
        unawaited(_onNativeRecordingChanged(captureEvent));
      });

      _isInitialized = true;

      // Start active subsystems
      await _applyRuntimeSubsystems();

      // Record initial session start & device snapshot safely in background
      _enqueueEvent(
        DiagnosticEvent(
          eventId: _idGenerator.generateEventId(),
          sessionId: session.sessionId,
          eventType: DiagnosticEventTypes.appStarted,
          timestamp: session.startedAt,
          platform: Platform.operatingSystem,
          isRecording: _recordingDetector.isRecording,
          attributes: <String, dynamic>{
            'application_id': _effectiveConfig.applicationId,
            'sdk_version': DiagnosticConstants.sdkVersion,
          },
        ),
      );

      // Recover any interrupted incidents and schedule periodic retention cleanup.
      await _incidentManager.recoverInterruptedIncidents();
      await _incidentRepo.cleanupRetention(
        retentionDays: _effectiveConfig.retentionDays,
        maxStorageMb: _effectiveConfig.maxStorageMb,
      );
      _retentionTimer = Timer.periodic(const Duration(hours: 6), (_) {
        unawaited(
          _incidentRepo.cleanupRetention(
            retentionDays: _effectiveConfig.retentionDays,
            maxStorageMb: _effectiveConfig.maxStorageMb,
          ),
        );
      });

      completer.complete();
    } catch (error, stack) {
      completer.completeError(error, stack);
      rethrow;
    } finally {
      _initializingFuture = null;
    }
  }

  /// Updates configuration dynamically at runtime without losing queued uploads.
  Future<void> updateConfig(DiagnosticConfig newConfig) async {
    _assertInitialized();
    DiagnosticConfigValidator.assertValid(newConfig);
    _baseConfig = newConfig;
    _effectiveConfig = newConfig;
    _logger.minimumLevel = newConfig.logLevel;
    _logger.enableConsoleOutput = newConfig.enableConsoleLogs;

    _rebuildRedactor(_effectiveConfig);
    _webViewReporter.updateRedactor(_redactor);
    _errorCollector.updateConfig(
      redactor: _redactor,
      maxStackTraceLength: _effectiveConfig.maxStackTraceLength,
    );
    _networkCollector.updateProbeSettings(
      reachabilityProbeHost: _effectiveConfig.reachabilityProbeHost,
      enableReachabilityProbe: _effectiveConfig.enableReachabilityProbe,
    );
    _incidentManager.updateConfig(_effectiveConfig);
    _uploadQueueManager.updateConfig(_effectiveConfig);
    for (final interceptor in _attachedInterceptors) {
      interceptor.updateConfig(_effectiveConfig);
    }

    await _applyRuntimeSubsystems();
  }

  /// Enables or disables diagnostic collection at runtime while preserving any
  /// pending upload queue items.
  Future<void> setDiagnosticsEnabled(bool enabled) async {
    _assertInitialized();
    await updateConfig(_baseConfig.copyWith(diagnosticsEnabled: enabled));
  }

  /// Updates application-level user consent at runtime.
  Future<void> setUserConsent(bool hasConsent) async {
    _assertInitialized();
    await updateConfig(_baseConfig.copyWith(hasUserConsent: hasConsent));
  }

  /// Applies a validated [DiagnosticRemoteConfig] onto the current base config.
  Future<void> applyRemoteConfig(DiagnosticRemoteConfig remoteConfig) async {
    _assertInitialized();
    final validation = DiagnosticConfigValidator.validateRemote(remoteConfig);
    if (!validation.isValid) {
      throw DiagnosticConfigValidationException(validation.errors);
    }
    final serialized = jsonEncode(remoteConfig.toJson());
    await _activeSecureStorage.writeRemoteConfigCache(serialized);
    await _uploadQueueRepo.saveConfiguration(
      configKey: 'remote_config',
      configJson: serialized,
      source: 'remote',
    );
    final merged = remoteConfig.applyTo(_baseConfig);
    _effectiveConfig = merged;
    _rebuildRedactor(_effectiveConfig);
    _webViewReporter.updateRedactor(_redactor);
    _errorCollector.updateConfig(
      redactor: _redactor,
      maxStackTraceLength: _effectiveConfig.maxStackTraceLength,
    );
    _incidentManager.updateConfig(_effectiveConfig);
    _uploadQueueManager.updateConfig(_effectiveConfig);
    for (final interceptor in _attachedInterceptors) {
      interceptor.updateConfig(_effectiveConfig);
    }
    await _applyRuntimeSubsystems();
  }

  /// Fetches and applies remote configuration from `remoteConfigUrl` or
  /// `remoteConfigFetcher` if configured.
  Future<DiagnosticConfig> refreshRemoteConfig() async {
    _assertInitialized();
    final merged = await _initializer.resolveEffectiveConfig(
      base: _baseConfig,
      secureStorage: _activeSecureStorage,
      configRepository: _uploadQueueRepo,
    );
    _effectiveConfig = merged;
    _incidentManager.updateConfig(_effectiveConfig);
    _uploadQueueManager.updateConfig(_effectiveConfig);
    for (final interceptor in _attachedInterceptors) {
      interceptor.updateConfig(_effectiveConfig);
    }
    await _applyRuntimeSubsystems();
    return _effectiveConfig;
  }

  /// Updates the authenticated user identifier for the current session.
  Future<void> setUserId(String? userId) async {
    _assertInitialized();
    await _lifecycle.setUserId(userId);
  }

  /// Attaches [DiagnosticDioInterceptor] to [dio] idempotently without
  /// adding duplicate interceptors.
  DiagnosticDioInterceptor attachDio(Dio dio) {
    _assertInitialized();
    for (final existing in dio.interceptors) {
      if (existing is DiagnosticDioInterceptor) {
        existing.updateConfig(_effectiveConfig);
        return existing;
      }
    }
    final interceptor = DiagnosticDioInterceptor(
      config: _effectiveConfig,
      sessionIdProvider: _currentSessionId,
      routeProvider: () => _navigationCollector.currentRoute,
      idGenerator: _idGenerator,
      logger: _logger,
      onApiLog: (apiLog) {
        if (!_canCollect || !_effectiveConfig.enableApiMonitoring) {
          return;
        }
        unawaited(_persistApiLogAndEvent(apiLog));
      },
    );
    dio.interceptors.add(interceptor);
    _attachedInterceptors.add(interceptor);
    return interceptor;
  }

  /// Returns a [NavigatorObserver] for tracking screen route transitions.
  DiagnosticNavigatorObserver addNavigatorObserver() {
    _assertInitialized();
    return _navigationCollector.createObserver();
  }

  /// Manually reports an application error with automatic redaction.
  void reportError({
    required Object error,
    StackTrace? stackTrace,
    String? source,
    bool isFatal = false,
    Map<String, dynamic> metadata = const <String, dynamic>{},
  }) {
    if (!_isInitialized ||
        !_canCollect ||
        !_effectiveConfig.enableErrorTracking) {
      return;
    }
    _errorCollector.recordError(
      error: error,
      stackTrace: stackTrace,
      sourceType: DiagnosticErrorSourceType.applicationManual,
      source: source,
      isFatal: isFatal,
      metadata: metadata,
    );
  }

  /// Reports a custom sanitized business/diagnostic event.
  void reportEvent({
    required String eventName,
    Map<String, dynamic> data = const <String, dynamic>{},
  }) {
    if (!_isInitialized || !_canCollect) {
      return;
    }
    final sanitizedData = _redactor.redactMap(data);
    _enqueueEvent(
      DiagnosticEvent(
        eventId: _idGenerator.generateEventId(),
        sessionId: _currentSessionId(),
        eventType: eventName.trim().isEmpty
            ? DiagnosticEventTypes.customEvent
            : eventName.trim(),
        timestamp: TimestampUtils.nowUtc(),
        platform: Platform.operatingSystem,
        route: _navigationCollector.currentRoute,
        isRecording: _recordingDetector.isRecording,
        attributes: sanitizedData,
      ),
    );
  }

  /// Manually triggers an incident capture and ZIP bundle creation.
  Future<DiagnosticIncident> triggerManualIncident({
    Map<String, dynamic> metadata = const <String, dynamic>{},
    bool finalizeImmediately = false,
  }) async {
    _assertInitialized();
    final sanitized = _redactor.redactMap(metadata);
    return _incidentManager.triggerManualIncident(
      triggerType: IncidentTriggerType.manual,
      metadata: sanitized,
      finalizeImmediately: finalizeImmediately,
    );
  }

  /// Queries stored diagnostic incidents.
  Future<List<DiagnosticIncident>> getIncidents({
    String? sessionId,
    IncidentLifecycleStatus? status,
    IncidentUploadStatus? uploadStatus,
    int limit = 100,
    int offset = 0,
  }) async {
    _assertInitialized();
    return _incidentRepo.listIncidents(
      sessionId: sessionId,
      status: status,
      uploadStatus: uploadStatus,
      limit: limit,
      offset: offset,
    );
  }

  /// Fetches full diagnostic details for [incidentId].
  Future<IncidentBundleDetails?> getIncidentLogs(String incidentId) async {
    _assertInitialized();
    return _incidentRepo.getIncidentDetails(incidentId);
  }

  /// Queries the upload status of [incidentId].
  Future<IncidentUploadStatus?> getUploadStatus(String incidentId) async {
    _assertInitialized();
    return _uploadQueueManager.getUploadStatus(incidentId);
  }

  /// Manually triggers upload for [incidentId].
  Future<UploadResult> uploadIncident(String incidentId) async {
    _assertInitialized();
    return _uploadQueueManager.uploadIncidentNow(incidentId);
  }

  /// Processes any pending upload queue jobs immediately if network allows.
  Future<void> processPendingUploads() async {
    _assertInitialized();
    await _uploadQueueManager.processQueue();
  }

  /// Collects a fresh privacy-safe device snapshot.
  Future<DeviceInfoModel> getDeviceInfo() async {
    _assertInitialized();
    return _deviceInfoCollector.collect(
      collectDeviceName: _effectiveConfig.collectDeviceName,
    );
  }

  /// Collects a fresh network connectivity and internet reachability snapshot.
  Future<NetworkInfoModel> getNetworkInfo() async {
    _assertInitialized();
    return _networkCollector.captureSnapshot(sessionId: _currentSessionId());
  }

  /// Returns native screenshot/recording detection capabilities and OS
  /// limitations for the current device.
  Future<Map<String, dynamic>> getCaptureCapabilities() async {
    return _platform.getCapabilities();
  }

  /// Runs SQLite integrity checks and returns database health metrics.
  Future<DatabaseHealthReport> getDatabaseHealth() async {
    _assertInitialized();
    return _database!.checkHealth();
  }

  /// Deletes all locally stored diagnostic sessions, events, logs, incidents,
  /// and ZIP bundles for privacy compliance.
  Future<void> deleteAllDiagnosticData() async {
    _assertInitialized();
    await _incidentRepo.deleteAllData();
    await _lifecycle.startSession(
      applicationId: _effectiveConfig.applicationId,
      platform: Platform.operatingSystem,
    );
  }

  /// Gracefully stops all listeners, restores original error handlers,
  /// flushes buffered events, and closes the database.
  Future<void> shutdown() async {
    if (!_isInitialized) {
      return;
    }
    _isInitialized = false;

    _retentionTimer?.cancel();
    _retentionTimer = null;

    _lifecycleCollector.stop();
    _errorCollector.stop();
    _navigationCollector.setEnabled(false);

    await _screenshotDetector.dispose();
    await _recordingDetector.dispose();
    await _platform.stopCaptureDetection();
    await _networkCollector.dispose();

    await _screenshotSub?.cancel();
    _screenshotSub = null;
    await _recordingSub?.cancel();
    _recordingSub = null;
    await _networkSub?.cancel();
    _networkSub = null;
    await _uploadSub?.cancel();
    _uploadSub = null;

    await _incidentManager.dispose();
    await _eventBuffer.dispose();
    await _uploadQueueManager.dispose();
    await _lifecycle.endSession();

    _attachedInterceptors.clear();

    if (_ownsDatabase && _database != null) {
      await _database!.close();
    }
    _database = null;
  }

  bool get _canCollect =>
      _isInitialized &&
      _effectiveConfig.diagnosticsEnabled &&
      _effectiveConfig.hasUserConsent;

  String _currentSessionId() =>
      _lifecycle.currentSession?.sessionId ?? 'unknown_session';

  void _rebuildRedactor(DiagnosticConfig config) {
    _redactor = DataRedactor(
      detector: SensitiveFieldDetector(
        extraSensitiveFields: config.sensitiveFieldNames,
        extraSensitiveHeaders: config.sensitiveHeaderNames,
      ),
    );
  }

  Future<void> _applyRuntimeSubsystems() async {
    final collect =
        _effectiveConfig.diagnosticsEnabled && _effectiveConfig.hasUserConsent;

    if (collect) {
      _lifecycleCollector.start();
    } else {
      _lifecycleCollector.stop();
    }

    _navigationCollector.setEnabled(
      collect && _effectiveConfig.enableNavigationTracking,
    );

    if (collect && _effectiveConfig.enableErrorTracking) {
      _errorCollector.start();
    } else {
      _errorCollector.stop();
    }

    if (collect && _effectiveConfig.enableNetworkMonitoring) {
      await _networkCollector.start(sessionId: _currentSessionId());
    } else {
      await _networkCollector.stop();
    }

    final wantScreenshots =
        collect && _effectiveConfig.enableScreenshotDetection;
    final wantRecording =
        collect && _effectiveConfig.enableScreenRecordingDetection;

    if (wantScreenshots || wantRecording) {
      final result = await _platform.startCaptureDetection(
        enableScreenshots: wantScreenshots,
        enableRecording: wantRecording,
      );
      if (wantScreenshots) {
        _screenshotDetector.start();
      } else {
        await _screenshotDetector.stop();
      }
      if (wantRecording) {
        final initialRec = result['isRecording'] == true;
        await _recordingDetector.start(initialIsRecording: initialRec);
      } else {
        await _recordingDetector.stop();
      }
    } else {
      await _screenshotDetector.stop();
      await _recordingDetector.stop();
      await _platform.stopCaptureDetection();
    }

    // Keep upload queue running even when collection is disabled so pending
    // bundles are never abandoned.
    _uploadQueueManager.start();
  }

  void _enqueueEvent(DiagnosticEvent event) {
    if (!_isInitialized) return;
    _eventBuffer.add(event);
  }

  Future<void> _onNativeScreenshot(NativeCaptureEvent captureEvent) async {
    if (!_canCollect || !_effectiveConfig.enableScreenshotDetection) {
      return;
    }
    try {
      final event = await _incidentManager.handleScreenshotTrigger(
        captureEvent,
      );
      if (event != null && !_screenshotEventController.isClosed) {
        _screenshotEventController.add(event);
      }
    } catch (error) {
      _logger.warning(
        'DiagnosticManager',
        'Failed handling screenshot event.',
        error: error,
      );
    }
  }

  Future<void> _onNativeRecordingChanged(
    NativeCaptureEvent captureEvent,
  ) async {
    if (!_canCollect || !_effectiveConfig.enableScreenRecordingDetection) {
      return;
    }
    try {
      final RecordingEventModel? recEvent;
      if (captureEvent.kind == NativeCaptureEventKind.recordingStarted) {
        recEvent = await _incidentManager.handleRecordingStarted(captureEvent);
      } else {
        recEvent = await _incidentManager.handleRecordingStopped(captureEvent);
      }
      if (recEvent != null && !_recordingEventController.isClosed) {
        _recordingEventController.add(recEvent);
      }
    } catch (error) {
      _logger.warning(
        'DiagnosticManager',
        'Failed handling recording state change.',
        error: error,
      );
    }
  }

  Future<void> _persistApiLogAndEvent(ApiLogModel apiLog) async {
    try {
      await _telemetryRepo.insertApiLog(apiLog);
      _enqueueEvent(
        DiagnosticEvent(
          eventId: _idGenerator.generateEventId(),
          sessionId: apiLog.sessionId,
          eventType: apiLog.errorType != null
              ? DiagnosticEventTypes.apiError
              : DiagnosticEventTypes.apiRequest,
          timestamp: apiLog.requestTimestamp,
          platform: Platform.operatingSystem,
          route: apiLog.route,
          isRecording: _recordingDetector.isRecording,
          attributes: <String, dynamic>{
            'request_id': apiLog.requestId,
            'method': apiLog.method,
            'endpoint': apiLog.endpoint,
            if (apiLog.statusCode != null) 'status_code': apiLog.statusCode,
            if (apiLog.durationMs != null) 'duration_ms': apiLog.durationMs,
            if (apiLog.errorType != null) 'error_type': apiLog.errorType,
          },
        ),
      );
    } catch (error) {
      _logger.warning(
        'DiagnosticManager',
        'Failed persisting API log.',
        error: error,
      );
    }
  }

  Future<void> _persistNetworkLogAndEvent(NetworkInfoModel info) async {
    try {
      await _telemetryRepo.insertNetworkLog(info);
      _enqueueEvent(
        DiagnosticEvent(
          eventId: _idGenerator.generateEventId(),
          sessionId: info.sessionId,
          eventType: info.eventType,
          timestamp: info.timestamp,
          platform: Platform.operatingSystem,
          route: _navigationCollector.currentRoute,
          isRecording: _recordingDetector.isRecording,
          attributes: <String, dynamic>{
            'connection_type': info.connectionType.name,
            'is_connected': info.isConnected,
            'has_internet_reachability': info.hasInternetReachability,
          },
        ),
      );
    } catch (error) {
      _logger.warning(
        'DiagnosticManager',
        'Failed persisting network log.',
        error: error,
      );
    }
  }

  Future<void> _persistErrorAndEvent(ErrorLogModel errorLog) async {
    try {
      await _telemetryRepo.insertErrorLog(errorLog);
      _enqueueEvent(
        DiagnosticEvent(
          eventId: _idGenerator.generateEventId(),
          sessionId: errorLog.sessionId,
          eventType: DiagnosticEventTypes.errorCaptured,
          timestamp: errorLog.timestamp,
          platform: Platform.operatingSystem,
          route: errorLog.route,
          isRecording: _recordingDetector.isRecording,
          attributes: <String, dynamic>{
            'error_id': errorLog.errorId,
            'error_type': errorLog.errorType,
            'source_type': errorLog.sourceType.name,
            if (errorLog.source != null) 'source': errorLog.source,
            'is_fatal': errorLog.isFatal,
          },
        ),
      );
    } catch (error) {
      _logger.warning(
        'DiagnosticManager',
        'Failed persisting error log.',
        error: error,
      );
    }
  }

  void _assertInitialized() {
    if (!_isInitialized) {
      throw StateError(
        'MobileDiagnosticSdk has not been initialized. '
        'Call MobileDiagnosticSdk.instance.initialize(...) first.',
      );
    }
  }
}
