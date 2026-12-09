import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk/src/collectors/error_collector.dart';
import 'package:mobile_diagnostic_sdk/src/collectors/navigation_collector.dart';
import 'package:mobile_diagnostic_sdk/src/security/data_redactor.dart';
import 'package:mobile_diagnostic_sdk/src/utils/diagnostic_id_generator.dart';

class _FakeDioAdapter implements HttpClientAdapter {
  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.uri.path == '/fail') {
      return ResponseBody.fromString(
        '{"error":"server_boom","token":"secret"}',
        500,
        headers: {
          Headers.contentTypeHeader: ['application/json'],
        },
      );
    }
    return ResponseBody.fromString(
      '{"ok":true,"otp":"4321"}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  group('DiagnosticDioInterceptor', () {
    test(
      'logs metadata by default without bodies/headers and redacts query params',
      () async {
        final recorded = <ApiLogModel>[];
        final dio = Dio()..httpClientAdapter = _FakeDioAdapter();
        dio.interceptors.add(
          DiagnosticDioInterceptor(
            config: const DiagnosticConfig(applicationId: 'app_1'),
            onApiLog: recorded.add,
            sessionIdProvider: () => 'ses_1',
            routeProvider: () => '/checkout',
          ),
        );

        final response = await dio.get<String>(
          'https://api.example.com/ok',
          queryParameters: {'token': 'raw_secret', 'page': '1'},
          options: Options(headers: {'Authorization': 'Bearer abc'}),
        );

        expect(response.statusCode, 200);
        expect(recorded.length, 1);
        final log = recorded.first;
        expect(log.endpoint.contains('raw_secret'), isFalse);
        expect(log.requestHeaders, isNull);
        expect(log.responseHeaders, isNull);
        expect(log.requestBody, isNull);
        expect(log.responseBody, isNull);
        expect(log.route, '/checkout');
        expect(log.statusCode, 200);
      },
    );

    test(
      'redacts bodies/headers when explicitly enabled and skips SDK internal requests',
      () async {
        final recorded = <ApiLogModel>[];
        final dio = Dio()..httpClientAdapter = _FakeDioAdapter();
        dio.interceptors.add(
          DiagnosticDioInterceptor(
            config: const DiagnosticConfig(
              applicationId: 'app_1',
              captureHeaders: true,
              captureRequestBodies: true,
              captureResponseBodies: true,
            ),
            onApiLog: recorded.add,
          ),
        );

        await dio.post<String>(
          'https://api.example.com/ok',
          data: {'password': 'secret', 'amount': 500},
          options: Options(headers: {'Authorization': 'Bearer jwt_secret'}),
        );

        // Internal SDK request should be ignored completely.
        await dio.get<String>(
          'https://api.example.com/ok',
          options: Options(
            extra: const {
              DiagnosticDioInterceptor.sdkInternalRequestExtraKey: true,
            },
          ),
        );

        expect(recorded.length, 1);
        expect(recorded.first.requestHeaders?['Authorization'], '[REDACTED]');
        expect(recorded.first.requestBody?.contains('secret'), isFalse);
        expect(recorded.first.responseBody?.contains('4321'), isFalse);
      },
    );
  });

  group('NavigationCollector & WebViewDiagnosticReporter', () {
    testWidgets('tracks Navigator push and pop transitions safely', (
      tester,
    ) async {
      final transitions = <String>[];
      final collector = NavigationCollector(
        onTransition: ({required transitionType, currentRoute, previousRoute}) {
          transitions.add('$transitionType:$previousRoute->$currentRoute');
        },
      );

      await tester.pumpWidget(
        WidgetsApp(
          color: const Color(0xFFFFFFFF),
          navigatorObservers: [collector.createObserver()],
          initialRoute: '/home?token=abc',
          onGenerateRoute: (settings) {
            if (settings.name == '/details') {
              return PageRouteBuilder<void>(
                settings: settings,
                pageBuilder: (_, _, _) => const Text('Details'),
              );
            }
            return PageRouteBuilder<void>(
              settings: settings,
              pageBuilder: (context, _, _) => GestureDetector(
                onTap: () => Navigator.of(context).pushNamed('/details'),
                child: const Text('Go'),
              ),
            );
          },
        ),
      );

      expect(collector.currentRoute, isNotNull);
      expect(collector.currentRoute!.contains('abc'), isFalse);

      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();
      expect(collector.currentRoute, '/details');
      expect(transitions.any((t) => t.startsWith('push:')), isTrue);
    });

    test('sanitizes WebView URLs before emitting events', () {
      final events = <DiagnosticEvent>[];
      final reporter = WebViewDiagnosticReporter(
        onEvent: events.add,
        redactor: DataRedactor(),
        idGenerator: DiagnosticIdGenerator(),
        sessionIdProvider: () => 'ses_1',
        routeProvider: () => '/webview',
        isRecordingProvider: () => false,
        platformName: 'android',
      );

      reporter.report(
        type: WebViewDiagnosticEventType.navigationStarted,
        webViewId: 'wv_1',
        url: 'https://bank.example.com/auth?otp=112233#secret_hash',
      );

      expect(events.length, 1);
      final recordedUrl = events.first.attributes['url'] as String;
      expect(recordedUrl.contains('112233'), isFalse);
      expect(recordedUrl.contains('secret_hash'), isFalse);
    });
  });

  group('ErrorCollector', () {
    test('preserves and restores FlutterError.onError and deduplicates', () {
      var hostCalledCount = 0;
      final originalHandler = FlutterError.onError;
      void hostHandler(FlutterErrorDetails details) {
        hostCalledCount++;
      }

      FlutterError.onError = hostHandler;
      final captured = <ErrorLogModel>[];
      final collector = ErrorCollector(
        onErrorCaptured: captured.add,
        sessionIdProvider: () => 'ses_1',
      );

      try {
        collector.start();
        final details = FlutterErrorDetails(
          exception: StateError('Boom with Bearer secret_token_123'),
          stack: StackTrace.current,
        );
        FlutterError.onError!(details);
        FlutterError.onError!(details); // Rapid duplicate suppressed

        expect(hostCalledCount, 2);
        expect(captured.length, 1);
        expect(captured.first.message.contains('secret_token_123'), isFalse);

        collector.stop();
        expect(FlutterError.onError == hostHandler, isTrue);
      } finally {
        FlutterError.onError = originalHandler;
      }
    });
  });
}
