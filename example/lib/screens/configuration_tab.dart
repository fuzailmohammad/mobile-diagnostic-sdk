import 'package:material_ui/material_ui.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';

/// Runtime configuration, remote config, and database health controls.
class ConfigurationTab extends StatefulWidget {
  /// Creates a [ConfigurationTab].
  const ConfigurationTab({
    super.key,
    required this.config,
    required this.databaseHealth,
    required this.onUpdateConfig,
    required this.onRefreshRemoteConfig,
    required this.onCheckDatabaseHealth,
    required this.onDeleteAllData,
  });

  final DiagnosticConfig config;
  final DatabaseHealthReport? databaseHealth;
  final Future<void> Function(DiagnosticConfig updated) onUpdateConfig;
  final Future<void> Function() onRefreshRemoteConfig;
  final Future<void> Function() onCheckDatabaseHealth;
  final Future<void> Function() onDeleteAllData;

  @override
  State<ConfigurationTab> createState() => _ConfigurationTabState();
}

class _ConfigurationTabState extends State<ConfigurationTab> {
  late bool _diagnosticsEnabled;
  late bool _userConsent;
  late bool _automaticUpload;
  late bool _wifiOnly;
  late bool _screenshots;
  late bool _recordings;
  late bool _apiMonitoring;
  late bool _networkMonitoring;
  late bool _navigationTracking;
  late bool _errorTracking;
  late bool _captureHeaders;
  late int _postEventSeconds;

  @override
  void initState() {
    super.initState();
    _syncFromConfig(widget.config);
  }

  @override
  void didUpdateWidget(covariant ConfigurationTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.config != widget.config) {
      _syncFromConfig(widget.config);
    }
  }

  void _syncFromConfig(DiagnosticConfig c) {
    _diagnosticsEnabled = c.diagnosticsEnabled;
    _userConsent = c.hasUserConsent;
    _automaticUpload = c.automaticUpload;
    _wifiOnly = c.wifiOnlyUpload;
    _screenshots = c.enableScreenshotDetection;
    _recordings = c.enableScreenRecordingDetection;
    _apiMonitoring = c.enableApiMonitoring;
    _networkMonitoring = c.enableNetworkMonitoring;
    _navigationTracking = c.enableNavigationTracking;
    _errorTracking = c.enableErrorTracking;
    _captureHeaders = c.captureHeaders;
    _postEventSeconds = c.postEventSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final health = widget.databaseHealth;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Diagnostics Enabled'),
                subtitle: const Text('Pause or resume diagnostic collection'),
                value: _diagnosticsEnabled,
                onChanged: (v) => setState(() => _diagnosticsEnabled = v),
              ),
              SwitchListTile(
                title: const Text('User Consent Granted'),
                value: _userConsent,
                onChanged: (v) => setState(() => _userConsent = v),
              ),
              SwitchListTile(
                title: const Text('Automatic Upload'),
                value: _automaticUpload,
                onChanged: (v) => setState(() => _automaticUpload = v),
              ),
              SwitchListTile(
                title: const Text('Wi-Fi Only Upload'),
                value: _wifiOnly,
                onChanged: (v) => setState(() => _wifiOnly = v),
              ),
              SwitchListTile(
                title: const Text('Screenshot Detection'),
                value: _screenshots,
                onChanged: (v) => setState(() => _screenshots = v),
              ),
              SwitchListTile(
                title: const Text('Screen Recording Detection'),
                value: _recordings,
                onChanged: (v) => setState(() => _recordings = v),
              ),
              SwitchListTile(
                title: const Text('API Monitoring (Dio)'),
                value: _apiMonitoring,
                onChanged: (v) => setState(() => _apiMonitoring = v),
              ),
              SwitchListTile(
                title: const Text('Network Monitoring'),
                value: _networkMonitoring,
                onChanged: (v) => setState(() => _networkMonitoring = v),
              ),
              SwitchListTile(
                title: const Text('Navigation Tracking'),
                value: _navigationTracking,
                onChanged: (v) => setState(() => _navigationTracking = v),
              ),
              SwitchListTile(
                title: const Text('Error Tracking'),
                value: _errorTracking,
                onChanged: (v) => setState(() => _errorTracking = v),
              ),
              SwitchListTile(
                title: const Text('Capture Redacted Headers'),
                value: _captureHeaders,
                onChanged: (v) => setState(() => _captureHeaders = v),
              ),
              ListTile(
                title: Text('Post-Trigger Window: $_postEventSeconds s'),
                subtitle: Slider(
                  min: 0,
                  max: 60,
                  divisions: 12,
                  value: _postEventSeconds.toDouble().clamp(0, 60),
                  onChanged: (v) =>
                      setState(() => _postEventSeconds = v.round()),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        widget.onUpdateConfig(
                          widget.config.copyWith(
                            diagnosticsEnabled: _diagnosticsEnabled,
                            hasUserConsent: _userConsent,
                            automaticUpload: _automaticUpload,
                            wifiOnlyUpload: _wifiOnly,
                            enableScreenshotDetection: _screenshots,
                            enableScreenRecordingDetection: _recordings,
                            enableApiMonitoring: _apiMonitoring,
                            enableNetworkMonitoring: _networkMonitoring,
                            enableNavigationTracking: _navigationTracking,
                            enableErrorTracking: _errorTracking,
                            captureHeaders: _captureHeaders,
                            postEventSeconds: _postEventSeconds,
                          ),
                        );
                      },
                      child: const Text('Apply Configuration'),
                    ),
                    OutlinedButton(
                      onPressed: widget.onRefreshRemoteConfig,
                      child: const Text('Fetch Remote Config'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Local Database Health',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (health == null)
                  const Text('Tap Check Health to inspect SQLite status.')
                else ...[
                  Text('Healthy: ${health.isHealthy}'),
                  Text('Encrypted: ${health.isEncrypted}'),
                  Text('Schema v${health.schemaVersion}'),
                  Text('Storage: ${health.databaseSizeBytes} bytes'),
                  Text(
                    'Counts: ${health.sessionCount} sessions, '
                    '${health.eventCount} events, '
                    '${health.incidentCount} incidents, '
                    '${health.pendingUploadCount} pending uploads',
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: widget.onCheckDatabaseHealth,
                      child: const Text('Check Health'),
                    ),
                    TextButton(
                      onPressed: widget.onDeleteAllData,
                      child: const Text('Delete All Diagnostic Data'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
