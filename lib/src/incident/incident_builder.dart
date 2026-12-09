import '../database/repositories/diagnostic_incident_repository.dart';
import '../models/diagnostic_incident.dart';
import '../models/incident_bundle_details.dart';

/// Assembles full diagnostic payloads for an incident from SQLite repositories.
class IncidentBuilder {
  /// Creates an [IncidentBuilder].
  IncidentBuilder(this._incidentRepository);

  final DiagnosticIncidentRepository _incidentRepository;

  /// Loads [IncidentBundleDetails] for [incidentId], or `null` if not found.
  Future<IncidentBundleDetails?> build(String incidentId) {
    return _incidentRepository.getIncidentDetails(incidentId);
  }

  /// Loads [IncidentBundleDetails] directly for a known [incident].
  Future<IncidentBundleDetails?> buildFromIncident(
    DiagnosticIncident incident,
  ) {
    return _incidentRepository.getIncidentDetails(incident.incidentId);
  }
}
