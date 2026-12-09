import 'dart:async';
import 'dart:collection';

import '../core/diagnostic_logger.dart';
import '../models/diagnostic_event.dart';

/// Asynchronous batch persistence callback for buffered events.
typedef EventBatchPersistCallback =
    Future<void> Function(List<DiagnosticEvent> events);

/// Bounded, non-blocking rolling buffer that batches [DiagnosticEvent]s
/// before asynchronous persistence to SQLite and supports immediate flushing
/// when an incident triggers.
class EventBuffer {
  /// Creates an [EventBuffer].
  EventBuffer({
    required EventBatchPersistCallback onFlushBatch,
    DiagnosticLogger? logger,
    this.maxPendingEvents = 200,
    this.maxInMemoryHistory = 500,
    this.batchSize = 20,
    this.flushInterval = const Duration(milliseconds: 500),
  }) : _onFlushBatch = onFlushBatch,
       _logger = logger ?? DiagnosticLogger();

  final EventBatchPersistCallback _onFlushBatch;
  final DiagnosticLogger _logger;

  /// Maximum pending un-flushed events retained in memory before oldest drop.
  final int maxPendingEvents;

  /// Maximum recent events kept in an in-memory ring cache for fast lookup.
  final int maxInMemoryHistory;

  /// Batch threshold triggering an eager flush.
  final int batchSize;

  /// Periodic debounce interval for flushing pending events.
  final Duration flushInterval;

  final ListQueue<DiagnosticEvent> _pendingQueue = ListQueue<DiagnosticEvent>();
  final Set<String> _pendingIds = <String>{};
  final ListQueue<DiagnosticEvent> _recentHistory =
      ListQueue<DiagnosticEvent>();

  Timer? _flushTimer;
  Future<void>? _activeFlush;
  bool _isDisposed = false;

  /// Recent events currently cached in memory.
  List<DiagnosticEvent> get recentHistory =>
      List<DiagnosticEvent>.unmodifiable(_recentHistory);

  /// Number of events currently awaiting persistence.
  int get pendingCount => _pendingQueue.length;

  /// Enqueues [event] without blocking the caller or UI thread.
  void add(DiagnosticEvent event) {
    if (_isDisposed) {
      return;
    }
    if (_pendingIds.contains(event.eventId)) {
      return;
    }

    if (_pendingQueue.length >= maxPendingEvents) {
      final dropped = _pendingQueue.removeFirst();
      _pendingIds.remove(dropped.eventId);
    }
    _pendingQueue.addLast(event);
    _pendingIds.add(event.eventId);

    if (_recentHistory.length >= maxInMemoryHistory) {
      _recentHistory.removeFirst();
    }
    _recentHistory.addLast(event);

    if (_pendingQueue.length >= batchSize) {
      unawaited(flush());
    } else {
      _scheduleFlush();
    }
  }

  /// Returns in-memory cached events inside `[start, end]`.
  List<DiagnosticEvent> getCachedEventsInWindow(DateTime start, DateTime end) {
    return _recentHistory
        .where((e) => !e.timestamp.isBefore(start) && !e.timestamp.isAfter(end))
        .toList(growable: false);
  }

  /// Flushes all pending events to the persistence callback immediately.
  Future<void> flush() async {
    if (_isDisposed) {
      return;
    }
    if (_activeFlush != null) {
      await _activeFlush;
      if (_pendingQueue.isEmpty) {
        return;
      }
    }

    final completer = Completer<void>();
    _activeFlush = completer.future;
    _flushTimer?.cancel();
    _flushTimer = null;

    try {
      while (_pendingQueue.isNotEmpty) {
        final batch = <DiagnosticEvent>[];
        while (_pendingQueue.isNotEmpty && batch.length < batchSize * 2) {
          final item = _pendingQueue.removeFirst();
          _pendingIds.remove(item.eventId);
          batch.add(item);
        }
        if (batch.isNotEmpty) {
          await _onFlushBatch(batch);
        }
      }
    } catch (error) {
      _logger.warning(
        'EventBuffer',
        'Failed to flush diagnostic event batch.',
        error: error,
      );
    } finally {
      _activeFlush = null;
      if (!completer.isCompleted) {
        completer.complete();
      }
    }
  }

  void _scheduleFlush() {
    if (_flushTimer != null || _isDisposed) {
      return;
    }
    _flushTimer = Timer(flushInterval, () {
      _flushTimer = null;
      unawaited(flush());
    });
  }

  /// Flushes remaining events and releases timers.
  Future<void> dispose() async {
    _flushTimer?.cancel();
    _flushTimer = null;
    await flush();
    _isDisposed = true;
    _pendingQueue.clear();
    _pendingIds.clear();
    _recentHistory.clear();
  }
}
