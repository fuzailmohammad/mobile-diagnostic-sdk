import '../core/diagnostic_constants.dart';
import '../models/diagnostic_event.dart';
import '../security/data_redactor.dart';
import '../utils/diagnostic_id_generator.dart';
import '../utils/network_utils.dart';
import '../utils/timestamp_utils.dart';

/// Supported WebView diagnostic lifecycle and error event categories.
enum WebViewDiagnosticEventType {
  opened,
  navigationStarted,
  navigationCompleted,
  httpError,
  jsError,
  jsBridgeEvent,
  closed,
}

/// Optional integration interface for host applications using
/// `webview_flutter`, `flutter_inappwebview`, or custom WebView widgets
/// without introducing a hard dependency on any WebView plugin.
class WebViewDiagnosticReporter {
  /// Creates a [WebViewDiagnosticReporter].
  WebViewDiagnosticReporter({
    required void Function(DiagnosticEvent event) onEvent,
    required DataRedactor redactor,
    required DiagnosticIdGenerator idGenerator,
    required String? Function() sessionIdProvider,
    required String? Function() routeProvider,
    required bool Function() isRecordingProvider,
    required String platformName,
  }) : _onEvent = onEvent,
       _redactor = redactor,
       _idGenerator = idGenerator,
       _sessionIdProvider = sessionIdProvider,
       _routeProvider = routeProvider,
       _isRecordingProvider = isRecordingProvider,
       _platformName = platformName;

  final void Function(DiagnosticEvent event) _onEvent;
  DataRedactor _redactor;
  final DiagnosticIdGenerator _idGenerator;
  final String? Function() _sessionIdProvider;
  final String? Function() _routeProvider;
  final bool Function() _isRecordingProvider;
  final String _platformName;

  /// Updates the active [DataRedactor] when configuration changes.
  void updateRedactor(DataRedactor redactor) {
    _redactor = redactor;
  }

  /// Reports a sanitized WebView diagnostic event.
  void report({
    required WebViewDiagnosticEventType type,
    String? webViewId,
    String? url,
    int? statusCode,
    String? errorMessage,
    String? bridgeChannel,
    Map<String, dynamic> metadata = const <String, dynamic>{},
  }) {
    final eventType = switch (type) {
      WebViewDiagnosticEventType.opened => DiagnosticEventTypes.webViewOpened,
      WebViewDiagnosticEventType.navigationStarted =>
        DiagnosticEventTypes.webViewNavigationStarted,
      WebViewDiagnosticEventType.navigationCompleted =>
        DiagnosticEventTypes.webViewNavigationCompleted,
      WebViewDiagnosticEventType.httpError =>
        DiagnosticEventTypes.webViewHttpError,
      WebViewDiagnosticEventType.jsError => DiagnosticEventTypes.webViewJsError,
      WebViewDiagnosticEventType.jsBridgeEvent =>
        DiagnosticEventTypes.webViewJsBridgeEvent,
      WebViewDiagnosticEventType.closed => DiagnosticEventTypes.webViewClosed,
    };

    final sanitizedUrl = url != null
        ? NetworkUtils.sanitizeUrl(
            url,
            redactAllQueryValues: true,
            stripFragment: true,
          )
        : null;

    final attributes = <String, dynamic>{
      'webview_id': ?webViewId,
      if (sanitizedUrl != null && sanitizedUrl.isNotEmpty) 'url': sanitizedUrl,
      'status_code': ?statusCode,
      if (errorMessage != null)
        'error_message': _redactor.redactText(errorMessage),
      'bridge_channel': ?bridgeChannel,
      if (metadata.isNotEmpty) 'metadata': _redactor.redactMap(metadata),
    };

    _onEvent(
      DiagnosticEvent(
        eventId: _idGenerator.generateEventId(),
        sessionId: _sessionIdProvider() ?? 'unknown_session',
        eventType: eventType,
        timestamp: TimestampUtils.nowUtc(),
        platform: _platformName,
        route: _routeProvider(),
        isRecording: _isRecordingProvider(),
        attributes: attributes,
      ),
    );
  }
}
