import 'dart:async';
import 'dart:io';

import '../collectors/network_info_collector.dart';
import '../config/diagnostic_config.dart';
import '../core/diagnostic_logger.dart';
import '../database/repositories/diagnostic_incident_repository.dart';
import '../database/repositories/upload_queue_repository.dart';
import '../models/diagnostic_incident.dart';
import '../models/network_info_model.dart';
import '../models/upload_result.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/timestamp_utils.dart';
import 'diagnostic_upload_service.dart';
import 'retry_manager.dart';

/// Persistently queues finalized incident ZIP bundles, processes uploads in
/// batches, respects network/Wi-Fi constraints, and retries transient failures
/// with exponential backoff and jitter.
class UploadQueueManager {
  /// Creates an [UploadQueueManager].
  UploadQueueManager({
    required DiagnosticConfig config,
    required UploadQueueRepository queueRepository,
    required DiagnosticIncidentRepository incidentRepository,
    required DiagnosticUploadService uploadService,
    required NetworkInfoCollector networkCollector,
    required DiagnosticIdGenerator idGenerator,
    required DiagnosticLogger logger,
    RetryManager? retryManager,
  }) : _config = config,
       _queueRepository = queueRepository,
       _incidentRepository = incidentRepository,
       _uploadService = uploadService,
       _networkCollector = networkCollector,
       _idGenerator = idGenerator,
       _logger = logger,
       _retryManager = retryManager ?? RetryManager();

  DiagnosticConfig _config;
  final UploadQueueRepository _queueRepository;
  final DiagnosticIncidentRepository _incidentRepository;
  final DiagnosticUploadService _uploadService;
  final NetworkInfoCollector _networkCollector;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;
  final RetryManager _retryManager;

  final StreamController<UploadResult> _statusController =
      StreamController<UploadResult>.broadcast();

  StreamSubscription<NetworkInfoModel>? _networkSubscription;
  Timer? _retryTimer;
  final Set<String> _inFlightIncidentIds = <String>{};
  bool _hasRecoveredStuckUploads = false;
  bool _isProcessing = false;
  bool _isDisposed = false;

  /// Broadcast stream of upload progress and completion events.
  Stream<UploadResult> get onUploadStatusChanged => _statusController.stream;

  /// Updates configuration dynamically at runtime.
  void updateConfig(DiagnosticConfig config) {
    _config = config;
    _uploadService.updateConfig(config);
  }

  /// Starts listening for network availability to drain pending uploads,
  /// recovering any jobs interrupted mid-upload in a prior launch.
  void start() {
    if (_isDisposed) {
      return;
    }
    _networkSubscription ??= _networkCollector.onNetworkChanged.listen((info) {
      if (info.isConnected && _config.automaticUpload) {
        unawaited(processQueue());
      }
    });
    if (_config.automaticUpload) {
      unawaited(processQueue());
    } else if (!_hasRecoveredStuckUploads) {
      _hasRecoveredStuckUploads = true;
      unawaited(_queueRepository.recoverStuckUploadingJobs());
    }
  }

  /// Enqueues [incident] for upload and optionally starts processing immediately.
  Future<void> enqueueIncident(
    DiagnosticIncident incident, {
    bool processImmediately = true,
  }) async {
    if (_isDisposed || incident.bundlePath == null) {
      return;
    }

    await _queueRepository.enqueue(
      queueId: _idGenerator.generateUploadId(),
      incidentId: incident.incidentId,
      bundlePath: incident.bundlePath!,
      idempotencyKey: incident.incidentId,
      maxRetries: _config.maxUploadRetries,
    );

    final updated = incident.copyWith(
      uploadStatus: IncidentUploadStatus.queued,
    );
    await _incidentRepository.upsertIncident(updated);

    _emitResult(
      UploadResult(
        incidentId: incident.incidentId,
        status: IncidentUploadStatus.queued,
        timestamp: TimestampUtils.nowUtc(),
        attemptNumber: incident.uploadAttempts,
      ),
    );

    if (processImmediately && _config.automaticUpload) {
      unawaited(processQueue());
    }
  }

  /// Triggers an immediate upload attempt for a specific [incidentId], even
  /// when automatic upload is disabled or previous retries exhausted.
  Future<UploadResult> uploadIncidentNow(
    String incidentId, {
    bool force = false,
  }) async {
    if (_isDisposed) {
      return UploadResult(
        incidentId: incidentId,
        status: IncidentUploadStatus.cancelled,
        timestamp: TimestampUtils.nowUtc(),
        errorMessage: 'UploadQueueManager has been disposed.',
        isRetryable: false,
      );
    }
    final incident = await _incidentRepository.getIncident(incidentId);
    if (incident == null) {
      return UploadResult(
        incidentId: incidentId,
        status: IncidentUploadStatus.failed,
        timestamp: TimestampUtils.nowUtc(),
        errorMessage: 'Incident $incidentId was not found.',
        isRetryable: false,
      );
    }
    if (!force && incident.uploadStatus == IncidentUploadStatus.uploaded) {
      final existingJob = await _queueRepository.getByIncidentId(incidentId);
      return UploadResult(
        incidentId: incidentId,
        status: IncidentUploadStatus.uploaded,
        timestamp: incident.uploadedAt ?? TimestampUtils.nowUtc(),
        attemptNumber: incident.uploadAttempts,
        httpStatusCode: existingJob?.lastHttpStatus,
        remoteReferenceId: existingJob?.remoteReferenceId,
      );
    }
    if (_inFlightIncidentIds.contains(incidentId)) {
      return UploadResult(
        incidentId: incidentId,
        status: IncidentUploadStatus.uploading,
        timestamp: TimestampUtils.nowUtc(),
        attemptNumber: incident.uploadAttempts,
        errorMessage: 'Upload already in progress for $incidentId.',
        isRetryable: true,
      );
    }
    if (incident.bundlePath == null) {
      return UploadResult(
        incidentId: incidentId,
        status: IncidentUploadStatus.failed,
        timestamp: TimestampUtils.nowUtc(),
        errorMessage: 'Incident bundle has not been generated yet.',
        isRetryable: false,
      );
    }

    _inFlightIncidentIds.add(incidentId);
    try {
      final existingJob = await _queueRepository.getByIncidentId(incidentId);
      final queueId = existingJob?.queueId ?? _idGenerator.generateUploadId();
      if (existingJob == null) {
        await _queueRepository.enqueue(
          queueId: queueId,
          incidentId: incidentId,
          bundlePath: incident.bundlePath!,
          idempotencyKey: incidentId,
          maxRetries: _config.maxUploadRetries,
        );
      }

      final nextAttempt =
          (existingJob?.attemptCount ?? incident.uploadAttempts) + 1;
      await _queueRepository.markUploading(queueId, nextAttempt);
      await _incidentRepository.upsertIncident(
        incident.copyWith(
          uploadStatus: IncidentUploadStatus.uploading,
          uploadAttempts: nextAttempt,
        ),
      );

      _emitResult(
        UploadResult(
          incidentId: incidentId,
          status: IncidentUploadStatus.uploading,
          timestamp: TimestampUtils.nowUtc(),
          attemptNumber: nextAttempt,
        ),
      );

      final result = await _uploadService.uploadBundle(
        incident: incident,
        bundleFile: File(incident.bundlePath!),
        idempotencyKey: existingJob?.idempotencyKey ?? incidentId,
        attemptNumber: nextAttempt,
      );

      await _applyUploadOutcome(
        queueId: queueId,
        incident: incident,
        attemptCount: nextAttempt,
        maxRetries: existingJob?.maxRetries ?? _config.maxUploadRetries,
        result: result,
      );
      return result;
    } finally {
      _inFlightIncidentIds.remove(incidentId);
    }
  }

  /// Queries the current persisted [IncidentUploadStatus] for [incidentId].
  Future<IncidentUploadStatus?> getUploadStatus(String incidentId) async {
    final incident = await _incidentRepository.getIncident(incidentId);
    return incident?.uploadStatus;
  }

  /// Processes due upload jobs in batches if network policy allows.
  Future<void> processQueue({int batchLimit = 5}) async {
    if (_isDisposed || _isProcessing) {
      return;
    }
    if (!_hasConfiguredTransport()) {
      return;
    }
    _isProcessing = true;
    _retryTimer?.cancel();
    _retryTimer = null;

    try {
      if (!_hasRecoveredStuckUploads) {
        _hasRecoveredStuckUploads = true;
        await _queueRepository.recoverStuckUploadingJobs();
      }
      final networkEligible = await _isNetworkEligibleForUpload();
      if (!networkEligible) {
        return;
      }

      final jobs = await _queueRepository.getDueJobs(
        TimestampUtils.nowUtc(),
        limit: batchLimit,
      );
      if (jobs.isEmpty) {
        return;
      }

      DateTime? earliestNextRetry;
      for (final job in jobs) {
        if (_isDisposed) break;
        if (_inFlightIncidentIds.contains(job.incidentId)) {
          continue;
        }
        final incident = await _incidentRepository.getIncident(job.incidentId);
        if (incident == null) {
          continue;
        }
        if (incident.uploadStatus == IncidentUploadStatus.uploaded) {
          await _queueRepository.markSucceeded(
            queueId: job.queueId,
            attemptCount: job.attemptCount,
          );
          continue;
        }

        _inFlightIncidentIds.add(job.incidentId);
        try {
          final nextAttempt = job.attemptCount + 1;
          await _queueRepository.markUploading(job.queueId, nextAttempt);
          await _incidentRepository.upsertIncident(
            incident.copyWith(
              uploadStatus: IncidentUploadStatus.uploading,
              uploadAttempts: nextAttempt,
            ),
          );
          _emitResult(
            UploadResult(
              incidentId: incident.incidentId,
              status: IncidentUploadStatus.uploading,
              timestamp: TimestampUtils.nowUtc(),
              attemptNumber: nextAttempt,
            ),
          );

          final result = await _uploadService.uploadBundle(
            incident: incident,
            bundleFile: File(job.bundlePath),
            idempotencyKey: job.idempotencyKey,
            attemptNumber: nextAttempt,
          );

          final nextRetryAt = await _applyUploadOutcome(
            queueId: job.queueId,
            incident: incident,
            attemptCount: nextAttempt,
            maxRetries: job.maxRetries,
            result: result,
          );

          if (nextRetryAt != null &&
              (earliestNextRetry == null ||
                  nextRetryAt.isBefore(earliestNextRetry))) {
            earliestNextRetry = nextRetryAt;
          }
        } finally {
          _inFlightIncidentIds.remove(job.incidentId);
        }
      }

      if (earliestNextRetry != null && !_isDisposed) {
        _scheduleRetry(earliestNextRetry);
      }
    } catch (error) {
      _logger.warning(
        'UploadQueueManager',
        'Error processing upload queue.',
        error: error,
      );
    } finally {
      _isProcessing = false;
    }
  }

  Future<DateTime?> _applyUploadOutcome({
    required String queueId,
    required DiagnosticIncident incident,
    required int attemptCount,
    required int maxRetries,
    required UploadResult result,
  }) async {
    if (result.isSuccess) {
      final now = TimestampUtils.nowUtc();
      await _queueRepository.markSucceeded(
        queueId: queueId,
        attemptCount: attemptCount,
        httpStatus: result.httpStatusCode,
        remoteReferenceId: result.remoteReferenceId,
      );
      await _incidentRepository.upsertIncident(
        incident.copyWith(
          status: IncidentLifecycleStatus.uploaded,
          uploadStatus: IncidentUploadStatus.uploaded,
          uploadAttempts: attemptCount,
          lastUploadError: null,
          uploadedAt: now,
        ),
      );
      _emitResult(result);
      return null;
    }

    final willRetry =
        result.isRetryable && attemptCount <= maxRetries && maxRetries > 0;
    final delay = _retryManager.computeBackoffDelay(attemptCount);
    final nextAttemptAt = TimestampUtils.nowUtc().add(delay);

    await _queueRepository.markFailed(
      queueId: queueId,
      attemptCount: attemptCount,
      willRetry: willRetry,
      nextAttemptAt: nextAttemptAt,
      errorMessage: result.errorMessage,
      httpStatus: result.httpStatusCode,
    );

    await _incidentRepository.upsertIncident(
      incident.copyWith(
        uploadStatus: willRetry
            ? IncidentUploadStatus.queued
            : IncidentUploadStatus.failed,
        uploadAttempts: attemptCount,
        lastUploadError: result.errorMessage,
      ),
    );

    _emitResult(
      UploadResult(
        incidentId: result.incidentId,
        status: willRetry ? IncidentUploadStatus.queued : result.status,
        timestamp: result.timestamp,
        attemptNumber: attemptCount,
        httpStatusCode: result.httpStatusCode,
        errorMessage: result.errorMessage,
        isRetryable: willRetry,
      ),
    );
    return willRetry ? nextAttemptAt : null;
  }

  bool _hasConfiguredTransport() {
    return _config.customUploadHandler != null ||
        _config.resolvedUploadUrl != null;
  }

  Future<bool> _isNetworkEligibleForUpload() async {
    final latest =
        _networkCollector.latest ?? await _networkCollector.captureSnapshot();
    if (!latest.isConnected) {
      return false;
    }
    if (_config.wifiOnlyUpload) {
      final hasUnmetered =
          latest.availableTransports.contains(DiagnosticNetworkType.wifi) ||
          latest.availableTransports.contains(DiagnosticNetworkType.ethernet);
      return hasUnmetered;
    }
    return true;
  }

  void _scheduleRetry(DateTime retryAt) {
    _retryTimer?.cancel();
    final delay = retryAt.difference(TimestampUtils.nowUtc());
    final safeDelay = delay > Duration.zero
        ? delay
        : const Duration(seconds: 1);
    _retryTimer = Timer(safeDelay, () {
      unawaited(processQueue());
    });
  }

  void _emitResult(UploadResult result) {
    if (!_statusController.isClosed) {
      _statusController.add(result);
    }
  }

  /// Cancels active uploads and timers without discarding queued DB rows.
  Future<void> dispose() async {
    _isDisposed = true;
    _retryTimer?.cancel();
    _retryTimer = null;
    await _networkSubscription?.cancel();
    _networkSubscription = null;
    _uploadService.dispose();
    if (!_statusController.isClosed) {
      await _statusController.close();
    }
  }
}
