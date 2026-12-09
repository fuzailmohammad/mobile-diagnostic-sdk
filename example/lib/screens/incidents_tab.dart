import 'package:material_ui/material_ui.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';

/// Displays local diagnostic incidents, upload statuses, and manual upload
/// triggers.
class IncidentsTab extends StatelessWidget {
  /// Creates an [IncidentsTab].
  const IncidentsTab({
    super.key,
    required this.incidents,
    required this.isLoading,
    required this.onRefresh,
    required this.onUploadIncident,
    required this.onOpenDetails,
  });

  final List<DiagnosticIncident> incidents;
  final bool isLoading;
  final Future<void> Function() onRefresh;
  final Future<void> Function(String incidentId) onUploadIncident;
  final void Function(DiagnosticIncident incident) onOpenDetails;

  @override
  Widget build(BuildContext context) {
    if (isLoading && incidents.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: incidents.isEmpty
          ? ListView(
              children: const [
                SizedBox(height: 120),
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text(
                      'No incidents captured yet.\n'
                      'Take a screenshot, record the screen, or trigger a manual incident from the Dashboard.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: incidents.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final incident = incidents[index];
                return Card(
                  child: ListTile(
                    onTap: () => onOpenDetails(incident),
                    leading: Icon(
                      _triggerIcon(incident.triggerType),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    title: Text(
                      '${incident.triggerType.name.toUpperCase()} • ${incident.status.name}',
                    ),
                    subtitle: Text(
                      '${incident.incidentId}\n'
                      'Upload: ${incident.uploadStatus.name} | '
                      'Triggers: ${incident.mergedTriggerCount}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      tooltip: 'Upload Now',
                      icon: const Icon(Icons.cloud_upload_outlined),
                      onPressed: incident.bundlePath == null
                          ? null
                          : () => onUploadIncident(incident.incidentId),
                    ),
                  ),
                );
              },
            ),
    );
  }

  IconData _triggerIcon(IncidentTriggerType type) {
    switch (type) {
      case IncidentTriggerType.screenshot:
        return Icons.screenshot;
      case IncidentTriggerType.screenRecording:
        return Icons.videocam;
      case IncidentTriggerType.error:
        return Icons.error_outline;
      case IncidentTriggerType.manual:
        return Icons.bug_report_outlined;
    }
  }
}
