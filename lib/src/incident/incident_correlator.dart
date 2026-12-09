import '../models/diagnostic_incident.dart';

/// Decision returned by [IncidentCorrelator] when evaluating a new trigger.
class IncidentCorrelationDecision {
  /// Creates an [IncidentCorrelationDecision].
  const IncidentCorrelationDecision._({
    required this.shouldMerge,
    this.targetIncident,
  });

  /// Creates a decision to open a new incident.
  const IncidentCorrelationDecision.createNew() : this._(shouldMerge: false);

  /// Creates a decision to merge into [incident].
  const IncidentCorrelationDecision.mergeInto(DiagnosticIncident incident)
    : this._(shouldMerge: true, targetIncident: incident);

  /// Whether the trigger should merge into [targetIncident].
  final bool shouldMerge;

  /// Existing collecting incident to merge into when [shouldMerge] is true.
  final DiagnosticIncident? targetIncident;
}

/// Evaluates whether incoming triggers should open a new incident or merge into
/// an active collecting incident to prevent duplicate bundles.
class IncidentCorrelator {
  /// Creates an [IncidentCorrelator].
  const IncidentCorrelator();

  /// Evaluates [openIncidents] against a trigger of [triggerType] at [triggerAt].
  IncidentCorrelationDecision evaluate({
    required List<DiagnosticIncident> openIncidents,
    required IncidentTriggerType triggerType,
    required DateTime triggerAt,
    required int mergeWindowSeconds,
    String? activeRecordingIncidentId,
  }) {
    if (openIncidents.isEmpty) {
      return const IncidentCorrelationDecision.createNew();
    }

    // If a screen recording incident is actively open and a screenshot happens
    // during recording, attach/merge into the active recording incident when
    // mergeWindowSeconds > 0, or if a duplicate recording-start arrives.
    if (activeRecordingIncidentId != null) {
      for (final incident in openIncidents) {
        if (incident.incidentId == activeRecordingIncidentId &&
            incident.status == IncidentLifecycleStatus.collecting) {
          if (triggerType == IncidentTriggerType.screenRecording ||
              mergeWindowSeconds > 0) {
            return IncidentCorrelationDecision.mergeInto(incident);
          }
        }
      }
    }

    if (mergeWindowSeconds <= 0) {
      return const IncidentCorrelationDecision.createNew();
    }

    final mergeWindow = Duration(seconds: mergeWindowSeconds);
    for (final incident in openIncidents) {
      if (incident.status != IncidentLifecycleStatus.collecting) {
        continue;
      }
      final diff = triggerAt.difference(incident.triggerTimestamp).abs();
      final withinExtendedWindow =
          !triggerAt.isBefore(incident.windowStart) &&
          !triggerAt.isAfter(incident.windowEnd.add(mergeWindow));
      if (diff <= mergeWindow ||
          (incident.triggerType == triggerType && withinExtendedWindow)) {
        return IncidentCorrelationDecision.mergeInto(incident);
      }
    }

    return const IncidentCorrelationDecision.createNew();
  }
}
