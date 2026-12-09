import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_diagnostic_sdk/mobile_diagnostic_sdk.dart';
import 'package:mobile_diagnostic_sdk/src/incident/event_buffer.dart';
import 'package:mobile_diagnostic_sdk/src/incident/incident_correlator.dart';
import 'package:mobile_diagnostic_sdk/src/upload/bundle_compressor.dart';

void main() {
  group('EventBuffer', () {
    test('batches events, deduplicates IDs, and flushes on demand', () async {
      final persisted = <DiagnosticEvent>[];
      final buffer = EventBuffer(
        onFlushBatch: (batch) async {
          persisted.addAll(batch);
        },
        batchSize: 5,
        flushInterval: const Duration(seconds: 10),
      );

      final now = DateTime.now().toUtc();
      buffer.add(
        DiagnosticEvent(
          eventId: 'evt_1',
          sessionId: 'ses_1',
          eventType: 'A',
          timestamp: now,
        ),
      );
      buffer.add(
        DiagnosticEvent(
          eventId: 'evt_1',
          sessionId: 'ses_1',
          eventType: 'A',
          timestamp: now,
        ),
      );
      buffer.add(
        DiagnosticEvent(
          eventId: 'evt_2',
          sessionId: 'ses_1',
          eventType: 'B',
          timestamp: now,
        ),
      );

      expect(buffer.pendingCount, 2);
      await buffer.flush();
      expect(buffer.pendingCount, 0);
      expect(persisted.length, 2);
      await buffer.dispose();
    });
  });

  group('IncidentCorrelator', () {
    test(
      'merges triggers within mergeWindowSeconds and separates outside window',
      () {
        const correlator = IncidentCorrelator();
        final t0 = DateTime.utc(2026, 12, 9, 12, 0, 0);
        final open = DiagnosticIncident(
          incidentId: 'inc_1',
          sessionId: 'ses_1',
          applicationId: 'app_1',
          triggerType: IncidentTriggerType.screenshot,
          triggerTimestamp: t0,
          windowStart: t0.subtract(const Duration(seconds: 300)),
          windowEnd: t0.add(const Duration(seconds: 60)),
          status: IncidentLifecycleStatus.collecting,
          uploadStatus: IncidentUploadStatus.pending,
        );

        final closeDecision = correlator.evaluate(
          openIncidents: [open],
          triggerType: IncidentTriggerType.screenshot,
          triggerAt: t0.add(const Duration(seconds: 10)),
          mergeWindowSeconds: 30,
        );
        expect(closeDecision.shouldMerge, isTrue);
        expect(closeDecision.targetIncident?.incidentId, 'inc_1');

        final farDecision = correlator.evaluate(
          openIncidents: [open],
          triggerType: IncidentTriggerType.manual,
          triggerAt: t0.add(const Duration(minutes: 5)),
          mergeWindowSeconds: 30,
        );
        expect(farDecision.shouldMerge, isFalse);
      },
    );
  });

  group('BundleCompressor', () {
    test(
      'creates valid ZIP archive with required JSON files and SHA-256 verification',
      () async {
        final tempDir = await Directory.systemTemp.createTemp(
          'mds_bundle_test_',
        );
        try {
          final now = DateTime.utc(2026, 12, 9, 12, 0, 0);
          final details = IncidentBundleDetails(
            incident: DiagnosticIncident(
              incidentId: 'inc_bundle_1',
              sessionId: 'ses_1',
              applicationId: 'app_1',
              triggerType: IncidentTriggerType.screenshot,
              triggerTimestamp: now,
              windowStart: now.subtract(const Duration(seconds: 300)),
              windowEnd: now.add(const Duration(seconds: 60)),
              status: IncidentLifecycleStatus.finalized,
              uploadStatus: IncidentUploadStatus.pending,
            ),
            deviceSnapshot: DeviceInfoModel(
              snapshotId: 'dev_1',
              capturedAt: now,
              installationId: 'inst_1',
              platform: 'android',
              osName: 'Android',
              osVersion: '15',
              manufacturer: 'Google',
              model: 'Pixel 9',
              isPhysicalDevice: true,
            ),
            events: [
              DiagnosticEvent(
                eventId: 'evt_nav_1',
                sessionId: 'ses_1',
                eventType: DiagnosticEventTypes.navigationTransition,
                timestamp: now,
                route: '/checkout',
              ),
            ],
          );

          final compressor = BundleCompressor();
          final result = await compressor.createBundle(
            details: details,
            outputDirectory: tempDir,
            maxBundleSizeBytes: 5 * 1024 * 1024,
            appVersion: '2.1.0',
            buildNumber: '42',
            packageIdentifier: 'com.example.app',
          );

          expect(await result.bundleFile.exists(), isTrue);
          expect(result.sizeBytes, greaterThan(0));
          expect(
            await compressor.verifyBundle(
              result.bundleFile,
              expectedSha256: result.checksumSha256,
            ),
            isTrue,
          );

          final bytes = await result.bundleFile.readAsBytes();
          final archive = ZipDecoder().decodeBytes(bytes);
          final names = archive.files.map((f) => f.name).toSet();

          for (final expected in const [
            'inc_bundle_1/manifest.json',
            'inc_bundle_1/device_info.json',
            'inc_bundle_1/app_info.json',
            'inc_bundle_1/network_history.json',
            'inc_bundle_1/api_history.json',
            'inc_bundle_1/navigation_history.json',
            'inc_bundle_1/error_history.json',
            'inc_bundle_1/recording_events.json',
            'inc_bundle_1/event_timeline.json',
            'inc_bundle_1/metadata.json',
          ]) {
            expect(
              names.contains(expected),
              isTrue,
              reason: 'Missing $expected',
            );
          }

          final manifestFile = archive.findFile('inc_bundle_1/manifest.json')!;
          final manifestJson =
              jsonDecode(utf8.decode(manifestFile.content as List<int>)) as Map;
          expect(manifestJson['contains_raw_media'], isFalse);
          expect(manifestJson['schema_version'], '1.0.0');
        } finally {
          if (await tempDir.exists()) {
            await tempDir.delete(recursive: true);
          }
        }
      },
    );
  });
}
