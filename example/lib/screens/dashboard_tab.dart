import 'package:material_ui/material_ui.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';

/// Main overview tab displaying SDK status, device info, network state,
/// capture capabilities, and interactive diagnostic triggers.
class DashboardTab extends StatelessWidget {
  /// Creates a [DashboardTab].
  const DashboardTab({
    super.key,
    required this.isInitialized,
    required this.diagnosticsEnabled,
    required this.isRecording,
    required this.deviceInfo,
    required this.networkInfo,
    required this.capabilities,
    required this.recentSignals,
    required this.lastUploadStatus,
    required this.onToggleEnabled,
    required this.onSendSampleApiCall,
    required this.onSendFailingApiCall,
    required this.onReportCustomEvent,
    required this.onReportManualError,
    required this.onReportWebViewEvent,
    required this.onTriggerManualIncident,
    required this.onNavigateSampleRoute,
    required this.onToggleShutdown,
  });

  final bool isInitialized;
  final bool diagnosticsEnabled;
  final bool isRecording;
  final DeviceInfoModel? deviceInfo;
  final NetworkInfoModel? networkInfo;
  final Map<String, dynamic> capabilities;
  final List<String> recentSignals;
  final String? lastUploadStatus;
  final ValueChanged<bool> onToggleEnabled;
  final VoidCallback onSendSampleApiCall;
  final VoidCallback onSendFailingApiCall;
  final VoidCallback onReportCustomEvent;
  final VoidCallback onReportManualError;
  final VoidCallback onReportWebViewEvent;
  final VoidCallback onTriggerManualIncident;
  final VoidCallback onNavigateSampleRoute;
  final VoidCallback onToggleShutdown;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _StatusHeaderCard(
          isInitialized: isInitialized,
          diagnosticsEnabled: diagnosticsEnabled,
          isRecording: isRecording,
          lastUploadStatus: lastUploadStatus,
          onToggleEnabled: onToggleEnabled,
          onToggleShutdown: onToggleShutdown,
        ),
        const SizedBox(height: 12),
        _ActionsCard(
          isInitialized: isInitialized,
          onSendSampleApiCall: onSendSampleApiCall,
          onSendFailingApiCall: onSendFailingApiCall,
          onReportCustomEvent: onReportCustomEvent,
          onReportManualError: onReportManualError,
          onReportWebViewEvent: onReportWebViewEvent,
          onTriggerManualIncident: onTriggerManualIncident,
          onNavigateSampleRoute: onNavigateSampleRoute,
        ),
        const SizedBox(height: 12),
        _NetworkCard(networkInfo: networkInfo),
        const SizedBox(height: 12),
        _DeviceCard(deviceInfo: deviceInfo, capabilities: capabilities),
        const SizedBox(height: 12),
        _SignalFeedCard(recentSignals: recentSignals),
      ],
    );
  }
}

class _StatusHeaderCard extends StatelessWidget {
  const _StatusHeaderCard({
    required this.isInitialized,
    required this.diagnosticsEnabled,
    required this.isRecording,
    required this.lastUploadStatus,
    required this.onToggleEnabled,
    required this.onToggleShutdown,
  });

  final bool isInitialized;
  final bool diagnosticsEnabled;
  final bool isRecording;
  final String? lastUploadStatus;
  final ValueChanged<bool> onToggleEnabled;
  final VoidCallback onToggleShutdown;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'SDK Status: ${isInitialized ? 'Initialized' : 'Stopped'}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Chip(label: Text(isRecording ? 'Recording Active' : 'Idle')),
              ],
            ),
            if (lastUploadStatus != null) ...[
              const SizedBox(height: 4),
              Text('Last Upload: $lastUploadStatus'),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Diagnostics Enabled'),
                    value: diagnosticsEnabled,
                    onChanged: isInitialized ? onToggleEnabled : null,
                  ),
                ),
                OutlinedButton(
                  onPressed: onToggleShutdown,
                  child: Text(isInitialized ? 'Shutdown' : 'Initialize'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionsCard extends StatelessWidget {
  const _ActionsCard({
    required this.isInitialized,
    required this.onSendSampleApiCall,
    required this.onSendFailingApiCall,
    required this.onReportCustomEvent,
    required this.onReportManualError,
    required this.onReportWebViewEvent,
    required this.onTriggerManualIncident,
    required this.onNavigateSampleRoute,
  });

  final bool isInitialized;
  final VoidCallback onSendSampleApiCall;
  final VoidCallback onSendFailingApiCall;
  final VoidCallback onReportCustomEvent;
  final VoidCallback onReportManualError;
  final VoidCallback onReportWebViewEvent;
  final VoidCallback onTriggerManualIncident;
  final VoidCallback onNavigateSampleRoute;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Interactive Diagnostic Triggers',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed: isInitialized ? onTriggerManualIncident : null,
                  icon: const Icon(Icons.bug_report),
                  label: const Text('Trigger Incident'),
                ),
                OutlinedButton.icon(
                  onPressed: isInitialized ? onSendSampleApiCall : null,
                  icon: const Icon(Icons.http),
                  label: const Text('Dio 200 Call'),
                ),
                OutlinedButton.icon(
                  onPressed: isInitialized ? onSendFailingApiCall : null,
                  icon: const Icon(Icons.warning_amber),
                  label: const Text('Dio 500 Error'),
                ),
                OutlinedButton.icon(
                  onPressed: isInitialized ? onReportCustomEvent : null,
                  icon: const Icon(Icons.bolt),
                  label: const Text('Custom Event'),
                ),
                OutlinedButton.icon(
                  onPressed: isInitialized ? onReportManualError : null,
                  icon: const Icon(Icons.error_outline),
                  label: const Text('Report Error'),
                ),
                OutlinedButton.icon(
                  onPressed: isInitialized ? onReportWebViewEvent : null,
                  icon: const Icon(Icons.web),
                  label: const Text('WebView Event'),
                ),
                OutlinedButton.icon(
                  onPressed: isInitialized ? onNavigateSampleRoute : null,
                  icon: const Icon(Icons.route),
                  label: const Text('Push Sample Route'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NetworkCard extends StatelessWidget {
  const _NetworkCard({required this.networkInfo});

  final NetworkInfoModel? networkInfo;

  @override
  Widget build(BuildContext context) {
    final info = networkInfo;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Network State',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            if (info == null)
              const Text('Collecting network telemetry...')
            else ...[
              Text('Connection: ${info.connectionType.name}'),
              Text('Interface Connected: ${info.isConnected}'),
              Text('Internet Reachable: ${info.hasInternetReachability}'),
              if (info.reachabilityLatencyMs != null)
                Text('Probe Latency: ${info.reachabilityLatencyMs} ms'),
            ],
          ],
        ),
      ),
    );
  }
}

class _DeviceCard extends StatelessWidget {
  const _DeviceCard({required this.deviceInfo, required this.capabilities});

  final DeviceInfoModel? deviceInfo;
  final Map<String, dynamic> capabilities;

  @override
  Widget build(BuildContext context) {
    final d = deviceInfo;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Device & Capture Capabilities',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            if (d == null)
              const Text('Collecting device info...')
            else ...[
              Text(
                'OS: ${d.osName} ${d.osVersion} (SDK: ${d.sdkVersion ?? '-'})',
              ),
              Text(
                'Device: ${d.manufacturer} ${d.model} (${d.modelIdentifier ?? '-'})',
              ),
              Text('Physical Device: ${d.isPhysicalDevice}'),
              Text('App: ${d.appVersion ?? '-'} (${d.buildNumber ?? '-'})'),
              Text('Installation ID: ${d.installationId}'),
              if (d.batteryLevel != null) Text('Battery: ${d.batteryLevel}%'),
            ],
            if (capabilities.isNotEmpty) ...[
              const Divider(),
              Text(
                'Screenshot Support: ${capabilities['screenshotDetectionSupport'] ?? 'unknown'}',
              ),
              Text(
                'Recording Support: ${capabilities['screenRecordingDetectionSupport'] ?? 'unknown'}',
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SignalFeedCard extends StatelessWidget {
  const _SignalFeedCard({required this.recentSignals});

  final List<String> recentSignals;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Live Capture & SDK Signal Feed',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            if (recentSignals.isEmpty)
              const Text(
                'No signals yet. Take a screenshot or trigger an action.',
              )
            else
              ...recentSignals
                  .take(12)
                  .map(
                    (line) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(line, style: const TextStyle(fontSize: 12)),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
