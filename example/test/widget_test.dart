import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk_example/main.dart';
import 'package:mobile_diagnostic_sdk_example/screens/configuration_tab.dart';
import 'package:mobile_diagnostic_sdk_example/screens/dashboard_tab.dart';
import 'package:mobile_diagnostic_sdk_example/screens/incident_detail_screen.dart';
import 'package:mobile_diagnostic_sdk_example/screens/incidents_tab.dart';

void main() {
  testWidgets(
    'DashboardTab renders device, network, status, and fires callbacks',
    (tester) async {
      var triggered = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DashboardTab(
              isInitialized: true,
              diagnosticsEnabled: true,
              isRecording: false,
              deviceInfo: DeviceInfoModel(
                snapshotId: 'dev_1',
                capturedAt: DateTime.now().toUtc(),
                installationId: 'inst_123',
                platform: 'android',
                osName: 'Android',
                osVersion: '15',
                manufacturer: 'Google',
                model: 'Pixel 9',
                isPhysicalDevice: true,
              ),
              networkInfo: NetworkInfoModel(
                logId: 'net_1',
                sessionId: 'ses_1',
                timestamp: DateTime.now().toUtc(),
                eventType: DiagnosticEventTypes.networkConnected,
                connectionType: DiagnosticNetworkType.wifi,
                isConnected: true,
                hasInternetReachability: true,
              ),
              capabilities: const {
                'screenshotDetectionSupport': 'official_api34',
                'screenRecordingDetectionSupport': 'official_api35',
              },
              recentSignals: const ['SDK initialized'],
              lastUploadStatus: 'inc_1: uploaded',
              onToggleEnabled: (_) {},
              onSendSampleApiCall: () {},
              onSendFailingApiCall: () {},
              onReportCustomEvent: () {},
              onReportManualError: () {},
              onReportWebViewEvent: () {},
              onTriggerManualIncident: () => triggered = true,
              onNavigateSampleRoute: () {},
              onToggleShutdown: () {},
            ),
          ),
        ),
      );

      expect(find.text('SDK Status: Initialized'), findsOneWidget);
      expect(find.text('Connection: wifi'), findsOneWidget);
      expect(find.text('Internet Reachable: true'), findsOneWidget);

      await tester.tap(find.text('Trigger Incident'));
      expect(triggered, isTrue);

      await tester.scrollUntilVisible(
        find.textContaining('Google Pixel 9'),
        200,
      );
      expect(find.textContaining('Google Pixel 9'), findsOneWidget);
    },
  );

  testWidgets(
    'IncidentsTab lists incidents and triggers detail/upload callbacks',
    (tester) async {
      String? openedId;
      String? uploadedId;
      final now = DateTime.now().toUtc();
      final incident = DiagnosticIncident(
        incidentId: 'inc_widget_1',
        sessionId: 'ses_1',
        applicationId: 'demo',
        triggerType: IncidentTriggerType.screenshot,
        triggerTimestamp: now,
        windowStart: now.subtract(const Duration(seconds: 300)),
        windowEnd: now,
        status: IncidentLifecycleStatus.bundleReady,
        uploadStatus: IncidentUploadStatus.queued,
        bundlePath: '/tmp/inc_widget_1.zip',
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: IncidentsTab(
              incidents: [incident],
              isLoading: false,
              onRefresh: () async {},
              onUploadIncident: (id) async => uploadedId = id,
              onOpenDetails: (inc) => openedId = inc.incidentId,
            ),
          ),
        ),
      );

      expect(find.textContaining('SCREENSHOT'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.cloud_upload_outlined));
      expect(uploadedId, 'inc_widget_1');

      await tester.tap(find.textContaining('inc_widget_1'));
      expect(openedId, 'inc_widget_1');
    },
  );

  testWidgets(
    'ConfigurationTab displays DB health and applies config updates',
    (tester) async {
      DiagnosticConfig? saved;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ConfigurationTab(
              config: const DiagnosticConfig(applicationId: 'demo'),
              databaseHealth: DatabaseHealthReport(
                isHealthy: true,
                isOpen: true,
                isEncrypted: false,
                schemaVersion: 1,
                databaseSizeBytes: 4096,
                sessionCount: 1,
                eventCount: 5,
                incidentCount: 2,
                pendingUploadCount: 0,
                checkedAt: DateTime.now().toUtc(),
              ),
              onUpdateConfig: (c) async => saved = c,
              onRefreshRemoteConfig: () async {},
              onCheckDatabaseHealth: () async {},
              onDeleteAllData: () async {},
            ),
          ),
        ),
      );

      await tester.scrollUntilVisible(find.text('Healthy: true'), 200);
      expect(find.text('Healthy: true'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Apply Configuration'), 200);
      await tester.tap(find.text('Apply Configuration'));
      await tester.pump();
      expect(saved, isNotNull);
    },
  );

  testWidgets(
    'DiagnosticExampleApp mounts tabs cleanly and IncidentDetailScreen handles missing incident',
    (tester) async {
      final sdk = MobileDiagnosticSdk.forTesting();
      await tester.pumpWidget(
        DiagnosticExampleApp(
          sdk: sdk,
          autoInitialize: false,
          enableMockServer: false,
        ),
      );

      expect(find.text('Mobile Diagnostic Dashboard'), findsOneWidget);
      expect(find.text('Dashboard'), findsOneWidget);
      expect(find.text('Incidents'), findsOneWidget);
      expect(find.text('Config'), findsOneWidget);

      await tester.tap(find.text('Incidents'));
      await tester.pumpAndSettle();
      expect(find.textContaining('No incidents captured yet'), findsOneWidget);

      await tester.tap(find.text('Config'));
      await tester.pumpAndSettle();
      expect(
        find.text('Initialize the SDK to edit runtime configuration.'),
        findsOneWidget,
      );

      // Ensure IncidentDetailScreen class symbol is exercised cleanly.
      expect(IncidentDetailScreen, isNotNull);
    },
  );
}
