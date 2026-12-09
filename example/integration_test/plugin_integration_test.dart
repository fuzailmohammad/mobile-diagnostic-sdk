import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Initializes SDK on device/simulator and inspects capabilities', (
    WidgetTester tester,
  ) async {
    final sdk = MobileDiagnosticSdk.instance;
    await sdk.initialize(
      const DiagnosticConfig(
        applicationId: 'mobile_diagnostic_integration_test',
        automaticUpload: false,
        postEventSeconds: 0,
      ),
    );

    expect(sdk.isInitialized, isTrue);

    final device = await sdk.getDeviceInfo();
    expect(device.installationId.isNotEmpty, isTrue);

    final capabilities = await sdk.getCaptureCapabilities();
    expect(capabilities.isNotEmpty, isTrue);

    final health = await sdk.getDatabaseHealth();
    expect(health.isHealthy, isTrue);

    final incident = await sdk.triggerManualIncident(
      metadata: const {'source': 'integration_test'},
      finalizeImmediately: true,
    );
    expect(incident.status, IncidentLifecycleStatus.bundleReady);

    await sdk.shutdown();
    expect(sdk.isInitialized, isFalse);
  });
}
