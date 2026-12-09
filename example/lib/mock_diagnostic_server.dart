import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Lightweight loopback HTTP server used by the example app to demonstrate
/// Dio API tracing, remote configuration retrieval, and multipart ZIP
/// diagnostic bundle uploads without external credentials.
class MockDiagnosticServer {
  HttpServer? _server;
  int _uploadCounter = 0;

  /// Base URL of the running loopback server, or `null` if not started.
  String? get baseUrl =>
      _server == null ? null : 'http://127.0.0.1:${_server!.port}';

  /// Full upload endpoint URL.
  String? get uploadUrl =>
      baseUrl == null ? null : '$baseUrl/diagnostics/upload';

  /// Sample API endpoint URL for testing Dio interception.
  String? get sampleApiUrl =>
      baseUrl == null ? null : '$baseUrl/api/loan-offer';

  /// Failing API endpoint URL for testing Dio error logging.
  String? get failingApiUrl => baseUrl == null ? null : '$baseUrl/api/fail';

  /// Remote configuration endpoint URL.
  String? get remoteConfigUrl =>
      baseUrl == null ? null : '$baseUrl/diagnostics/remote-config';

  /// Starts listening on an ephemeral loopback port.
  Future<void> start() async {
    if (_server != null) return;
    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server!.listen(_handleRequest);
  }

  Future<void> _handleRequest(HttpRequest request) async {
    try {
      final path = request.uri.path;
      if (path == '/diagnostics/upload' && request.method == 'POST') {
        var totalBytes = 0;
        await for (final chunk in request) {
          totalBytes += chunk.length;
        }
        _uploadCounter++;
        final responseBody = jsonEncode(<String, dynamic>{
          'acknowledged': true,
          'reference_id': 'mock_ref_$_uploadCounter',
          'received_bytes': totalBytes,
        });
        request.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.json
          ..write(responseBody);
        await request.response.close();
        return;
      }

      if (path == '/diagnostics/remote-config' && request.method == 'GET') {
        final remoteJson = jsonEncode(<String, dynamic>{
          'diagnostics_enabled': true,
          'capture': {
            'screenshots': true,
            'recordings': true,
            'api_logs': true,
            'navigation': true,
            'network': true,
            'errors': true,
          },
          'incident': {
            'pre_event_seconds': 300,
            'post_event_seconds': 5,
            'merge_window_seconds': 15,
          },
          'upload': {'mode': 'automatic', 'wifi_only': false, 'max_retries': 5},
          'storage': {'max_storage_mb': 50, 'retention_days': 7},
          'privacy': {
            'capture_request_bodies': false,
            'capture_response_bodies': false,
            'capture_headers': false,
          },
        });
        request.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.json
          ..write(remoteJson);
        await request.response.close();
        return;
      }

      if (path == '/api/loan-offer') {
        await request.drain<void>();
        request.response
          ..statusCode = HttpStatus.ok
          ..headers.contentType = ContentType.json
          ..write(
            jsonEncode(<String, dynamic>{
              'status': 'approved',
              'offer_id': 'offer_9021',
              'token': 'sensitive_demo_token_should_be_redacted',
            }),
          );
        await request.response.close();
        return;
      }

      if (path == '/api/fail') {
        await request.drain<void>();
        request.response
          ..statusCode = HttpStatus.internalServerError
          ..headers.contentType = ContentType.json
          ..write(
            jsonEncode(<String, dynamic>{
              'error': 'Simulated backend 500 error',
            }),
          );
        await request.response.close();
        return;
      }

      request.response.statusCode = HttpStatus.notFound;
      await request.response.close();
    } catch (_) {
      try {
        request.response.statusCode = HttpStatus.internalServerError;
        await request.response.close();
      } catch (_) {}
    }
  }

  /// Stops the loopback server.
  Future<void> stop() async {
    final server = _server;
    _server = null;
    if (server != null) {
      await server.close(force: true);
    }
  }
}
