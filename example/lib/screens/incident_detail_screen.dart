import 'package:material_ui/material_ui.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';

/// Displays full correlated diagnostic telemetry for a single incident.
class IncidentDetailScreen extends StatefulWidget {
  /// Creates an [IncidentDetailScreen].
  const IncidentDetailScreen({
    super.key,
    required this.sdk,
    required this.incidentId,
  });

  final MobileDiagnosticSdk sdk;
  final String incidentId;

  @override
  State<IncidentDetailScreen> createState() => _IncidentDetailScreenState();
}

class _IncidentDetailScreenState extends State<IncidentDetailScreen> {
  IncidentBundleDetails? _details;
  bool _loading = true;
  bool _uploading = false;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    setState(() => _loading = true);
    final details = await widget.sdk.getIncidentLogs(widget.incidentId);
    if (!mounted) return;
    setState(() {
      _details = details;
      _loading = false;
    });
  }

  Future<void> _uploadNow() async {
    setState(() {
      _uploading = true;
      _statusMessage = null;
    });
    final result = await widget.sdk.uploadIncident(widget.incidentId);
    await _loadDetails();
    if (!mounted) return;
    setState(() {
      _uploading = false;
      _statusMessage = result.isSuccess
          ? 'Uploaded (${result.remoteReferenceId ?? 'OK'})'
          : 'Upload ${result.status.name}: ${result.errorMessage ?? 'failed'}';
    });
  }

  @override
  Widget build(BuildContext context) {
    final details = _details;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Incident Details'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadDetails,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : details == null
          ? const Center(child: Text('Incident not found.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _SummaryCard(
                  incident: details.incident,
                  uploading: _uploading,
                  statusMessage: _statusMessage,
                  onUpload: _uploadNow,
                ),
                const SizedBox(height: 12),
                if (details.deviceSnapshot != null)
                  _SectionCard(
                    title: 'Device Snapshot',
                    children: [
                      _kv(
                        'Platform',
                        '${details.deviceSnapshot!.osName} ${details.deviceSnapshot!.osVersion}',
                      ),
                      _kv(
                        'Model',
                        '${details.deviceSnapshot!.manufacturer} ${details.deviceSnapshot!.model}',
                      ),
                      _kv(
                        'App',
                        '${details.deviceSnapshot!.appVersion} (${details.deviceSnapshot!.buildNumber})',
                      ),
                      _kv(
                        'Installation ID',
                        details.deviceSnapshot!.installationId,
                      ),
                    ],
                  ),
                _SectionCard(
                  title: 'Event Timeline (${details.events.length})',
                  children: details.events.isEmpty
                      ? [const Text('No events recorded in window.')]
                      : details.events
                            .map(
                              (e) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(e.eventType),
                                subtitle: Text(
                                  '${e.timestamp.toIso8601String()} | route: ${e.route ?? '-'}',
                                ),
                              ),
                            )
                            .toList(),
                ),
                _SectionCard(
                  title: 'API History (${details.apiLogs.length})',
                  children: details.apiLogs.isEmpty
                      ? [const Text('No API requests recorded.')]
                      : details.apiLogs
                            .map(
                              (a) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text('${a.method} ${a.endpoint}'),
                                subtitle: Text(
                                  'Status: ${a.statusCode ?? a.errorType ?? 'N/A'} | ${a.durationMs ?? 0}ms',
                                ),
                              ),
                            )
                            .toList(),
                ),
                _SectionCard(
                  title: 'Network History (${details.networkLogs.length})',
                  children: details.networkLogs.isEmpty
                      ? [const Text('No network transitions recorded.')]
                      : details.networkLogs
                            .map(
                              (n) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  '${n.eventType} (${n.connectionType.name})',
                                ),
                                subtitle: Text(
                                  'Connected: ${n.isConnected} | Internet: ${n.hasInternetReachability}',
                                ),
                              ),
                            )
                            .toList(),
                ),
                _SectionCard(
                  title: 'Error History (${details.errorLogs.length})',
                  children: details.errorLogs.isEmpty
                      ? [const Text('No errors recorded.')]
                      : details.errorLogs
                            .map(
                              (err) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(
                                  '${err.errorType} (${err.source ?? err.sourceType.name})',
                                ),
                                subtitle: Text(err.message),
                              ),
                            )
                            .toList(),
                ),
                _SectionCard(
                  title: 'Recording Events (${details.recordingEvents.length})',
                  children: details.recordingEvents.isEmpty
                      ? [const Text('No recording events in window.')]
                      : details.recordingEvents
                            .map(
                              (r) => ListTile(
                                dense: true,
                                contentPadding: EdgeInsets.zero,
                                title: Text(r.eventType.name.toUpperCase()),
                                subtitle: Text(
                                  'Method: ${r.detectionMethod ?? '-'} | Duration: ${r.durationSeconds ?? 0}s',
                                ),
                              ),
                            )
                            .toList(),
                ),
              ],
            ),
    );
  }

  Widget _kv(String key, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              key,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.incident,
    required this.uploading,
    required this.statusMessage,
    required this.onUpload,
  });

  final DiagnosticIncident incident;
  final bool uploading;
  final String? statusMessage;
  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              incident.incidentId,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Trigger: ${incident.triggerType.name}'),
            Text('Lifecycle: ${incident.status.name}'),
            Text('Upload Status: ${incident.uploadStatus.name}'),
            Text('Attempts: ${incident.uploadAttempts}'),
            if (incident.bundleSizeBytes != null)
              Text('Bundle Size: ${incident.bundleSizeBytes} bytes'),
            if (incident.bundleChecksumSha256 != null)
              Text(
                'SHA-256: ${incident.bundleChecksumSha256!.substring(0, 16)}...',
              ),
            if (incident.lastUploadError != null)
              Text(
                'Last Error: ${incident.lastUploadError}',
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            if (statusMessage != null) ...[
              const SizedBox(height: 8),
              Text(statusMessage!),
            ],
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: uploading || incident.bundlePath == null
                  ? null
                  : onUpload,
              icon: uploading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_upload),
              label: const Text('Upload Incident Bundle'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleSmall),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }
}
