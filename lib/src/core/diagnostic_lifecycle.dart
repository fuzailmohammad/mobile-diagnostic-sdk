import '../collectors/app_info_collector.dart';
import '../core/diagnostic_logger.dart';
import '../database/repositories/diagnostic_session_repository.dart';
import '../models/diagnostic_session.dart';
import '../security/secure_storage_manager.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/timestamp_utils.dart';

/// Manages the lifecycle of diagnostic sessions and binds application session
/// state to user identity updates.
class DiagnosticLifecycle {
  /// Creates a [DiagnosticLifecycle].
  DiagnosticLifecycle({
    required DiagnosticSessionRepository sessionRepository,
    required SecureStorageManager secureStorage,
    required AppInfoCollector appInfoCollector,
    required DiagnosticIdGenerator idGenerator,
    required DiagnosticLogger logger,
  }) : _sessionRepository = sessionRepository,
       _secureStorage = secureStorage,
       _appInfoCollector = appInfoCollector,
       _idGenerator = idGenerator,
       _logger = logger;

  final DiagnosticSessionRepository _sessionRepository;
  final SecureStorageManager _secureStorage;
  final AppInfoCollector _appInfoCollector;
  final DiagnosticIdGenerator _idGenerator;
  final DiagnosticLogger _logger;

  DiagnosticSession? _currentSession;
  String? _userId;

  /// Active diagnostic session, if started.
  DiagnosticSession? get currentSession => _currentSession;

  /// Active authenticated user ID, if set.
  String? get userId => _userId;

  /// Starts a fresh diagnostic session and closes any stale sessions from
  /// prior crashed/terminated runs.
  Future<DiagnosticSession> startSession({
    required String applicationId,
    required String platform,
  }) async {
    final now = TimestampUtils.nowUtc();
    try {
      await _sessionRepository.closeDanglingSessions(now);
    } catch (error) {
      _logger.warning(
        'DiagnosticLifecycle',
        'Failed to close prior dangling sessions.',
        error: error,
      );
    }

    final installationId = await _secureStorage.getOrCreateInstallationId();
    final appInfo = await _appInfoCollector.collect();
    final session = DiagnosticSession(
      sessionId: _idGenerator.generateSessionId(),
      applicationId: applicationId,
      installationId: installationId,
      startedAt: now,
      userId: _userId,
      appVersion: appInfo.version,
      buildNumber: appInfo.buildNumber,
      platform: platform,
      isActive: true,
    );

    await _sessionRepository.upsertSession(session);
    _currentSession = session;
    return session;
  }

  /// Associates [userId] with the active session.
  Future<void> setUserId(String? userId) async {
    _userId = userId;
    final active = _currentSession;
    if (active != null) {
      final updated = active.copyWith(userId: userId);
      _currentSession = updated;
      await _sessionRepository.updateUserId(active.sessionId, userId);
    }
  }

  /// Marks the active session as ended cleanly.
  Future<void> endSession() async {
    final active = _currentSession;
    if (active == null) {
      return;
    }
    final endedAt = TimestampUtils.nowUtc();
    _currentSession = active.copyWith(endedAt: endedAt, isActive: false);
    try {
      await _sessionRepository.endSession(active.sessionId, endedAt);
    } catch (error) {
      _logger.warning(
        'DiagnosticLifecycle',
        'Failed to persist session end.',
        error: error,
      );
    }
  }
}
