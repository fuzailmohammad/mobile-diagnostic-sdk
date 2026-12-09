import 'dart:collection';
import 'dart:developer' as developer;

import '../security/data_redactor.dart';

/// Severity levels for SDK internal diagnostic logs.
enum DiagnosticLogLevel { debug, info, warning, error }

/// Structured internal log entry produced by the SDK.
class DiagnosticLogEntry {
  /// Creates a [DiagnosticLogEntry].
  const DiagnosticLogEntry({
    required this.timestamp,
    required this.level,
    required this.tag,
    required this.message,
    this.error,
    this.context,
  });

  /// UTC timestamp of the log entry.
  final DateTime timestamp;

  /// Log severity level.
  final DiagnosticLogLevel level;

  /// Subsystem tag (e.g. `Database`, `UploadService`, `ScreenshotDetector`).
  final String tag;

  /// Human-readable diagnostic message.
  final String message;

  /// Optional sanitized error description.
  final String? error;

  /// Optional structured key-value context.
  final Map<String, Object?>? context;

  /// Serializes this entry to JSON.
  Map<String, dynamic> toJson() => {
    'timestamp': timestamp.toUtc().toIso8601String(),
    'level': level.name,
    'tag': tag,
    'message': message,
    if (error != null) 'error': error,
    if (context != null && context!.isNotEmpty) 'context': context,
  };
}

/// Callback invoked when the SDK emits an internal diagnostic log.
typedef DiagnosticLogListener = void Function(DiagnosticLogEntry entry);

/// Structured logger used internally by [MobileDiagnosticSdk].
///
/// Logging failures are silently absorbed so the SDK never destabilizes
/// the host application.
class DiagnosticLogger {
  /// Creates a [DiagnosticLogger].
  DiagnosticLogger({
    this.minimumLevel = DiagnosticLogLevel.info,
    this.enableConsoleOutput = false,
    this.maxBufferedEntries = 200,
    DiagnosticLogListener? listener,
  }) : _listener = listener;

  /// Minimum log level emitted by this logger.
  DiagnosticLogLevel minimumLevel;

  /// Whether logs are forwarded to `dart:developer` log output.
  bool enableConsoleOutput;

  /// Maximum number of recent log entries kept in memory.
  final int maxBufferedEntries;

  DiagnosticLogListener? _listener;
  final ListQueue<DiagnosticLogEntry> _recentEntries =
      ListQueue<DiagnosticLogEntry>();
  final DataRedactor _redactor = DataRedactor();

  /// Sets or clears an external log listener.
  set listener(DiagnosticLogListener? value) => _listener = value;

  /// Returns an immutable snapshot of recent internal SDK logs.
  List<DiagnosticLogEntry> get recentEntries =>
      List<DiagnosticLogEntry>.unmodifiable(_recentEntries);

  /// Emits a debug-level log.
  void debug(String tag, String message, {Map<String, Object?>? context}) {
    log(DiagnosticLogLevel.debug, tag, message, context: context);
  }

  /// Emits an info-level log.
  void info(String tag, String message, {Map<String, Object?>? context}) {
    log(DiagnosticLogLevel.info, tag, message, context: context);
  }

  /// Emits a warning-level log.
  void warning(
    String tag,
    String message, {
    Object? error,
    Map<String, Object?>? context,
  }) {
    log(
      DiagnosticLogLevel.warning,
      tag,
      message,
      error: error,
      context: context,
    );
  }

  /// Emits an error-level log.
  void error(
    String tag,
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?>? context,
  }) {
    log(
      DiagnosticLogLevel.error,
      tag,
      message,
      error: error,
      stackTrace: stackTrace,
      context: context,
    );
  }

  /// Records a structured log entry if [level] meets [minimumLevel].
  void log(
    DiagnosticLogLevel level,
    String tag,
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, Object?>? context,
  }) {
    if (level.index < minimumLevel.index) {
      return;
    }
    try {
      final sanitizedMessage = _redactor.redactText(message);
      final sanitizedError = error == null
          ? null
          : _redactor.redactText(error.toString());
      final entry = DiagnosticLogEntry(
        timestamp: DateTime.now().toUtc(),
        level: level,
        tag: tag,
        message: sanitizedMessage,
        error: sanitizedError,
        context: context == null ? null : _redactor.redactMap(context),
      );
      if (maxBufferedEntries > 0) {
        if (_recentEntries.length >= maxBufferedEntries) {
          _recentEntries.removeFirst();
        }
        _recentEntries.addLast(entry);
      }
      if (enableConsoleOutput) {
        developer.log(
          '[$tag] $sanitizedMessage${sanitizedError != null ? ' ($sanitizedError)' : ''}',
          name: 'MobileDiagnosticSdk',
          level: _toDeveloperLevel(level),
          error: sanitizedError,
          stackTrace: stackTrace,
        );
      }
      _listener?.call(entry);
    } catch (_) {
      // Never allow internal logging to throw into host code.
    }
  }

  /// Clears buffered in-memory entries.
  void clear() {
    _recentEntries.clear();
  }

  static int _toDeveloperLevel(DiagnosticLogLevel level) {
    switch (level) {
      case DiagnosticLogLevel.debug:
        return 500;
      case DiagnosticLogLevel.info:
        return 800;
      case DiagnosticLogLevel.warning:
        return 900;
      case DiagnosticLogLevel.error:
        return 1000;
    }
  }
}
