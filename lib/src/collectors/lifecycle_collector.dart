import 'package:flutter/widgets.dart';

import '../core/diagnostic_constants.dart';
import '../core/diagnostic_logger.dart';

/// Callback invoked when an application lifecycle event is observed.
typedef LifecycleEventCallback =
    void Function(String eventType, Map<String, dynamic> attributes);

/// Observes Flutter [AppLifecycleState] transitions without registering
/// duplicate observers.
class LifecycleCollector with WidgetsBindingObserver {
  /// Creates a [LifecycleCollector].
  LifecycleCollector({
    required LifecycleEventCallback onLifecycleEvent,
    DiagnosticLogger? logger,
  }) : _onLifecycleEvent = onLifecycleEvent,
       _logger = logger ?? DiagnosticLogger();

  final LifecycleEventCallback _onLifecycleEvent;
  final DiagnosticLogger _logger;

  bool _isRegistered = false;
  AppLifecycleState? _lastState;
  bool _isForeground = true;

  /// Latest observed [AppLifecycleState].
  AppLifecycleState? get lastState => _lastState;

  /// Whether the application is currently considered in the foreground.
  bool get isForeground => _isForeground;

  /// Registers this observer with [WidgetsBinding] if not already registered.
  void start() {
    if (_isRegistered) {
      return;
    }
    try {
      final binding = WidgetsBinding.instance;
      binding.addObserver(this);
      _isRegistered = true;
      _lastState = binding.lifecycleState;
      _isForeground =
          _lastState == null ||
          _lastState == AppLifecycleState.resumed ||
          _lastState == AppLifecycleState.inactive;
    } catch (error) {
      _logger.warning(
        'LifecycleCollector',
        'WidgetsBinding not ready; lifecycle observer deferred.',
        error: error,
      );
    }
  }

  /// Removes this observer from [WidgetsBinding].
  void stop() {
    if (!_isRegistered) {
      return;
    }
    try {
      WidgetsBinding.instance.removeObserver(this);
    } catch (_) {
      // Ignore during teardown.
    }
    _isRegistered = false;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final previous = _lastState;
    _lastState = state;

    final wasForeground = _isForeground;
    if (state == AppLifecycleState.resumed) {
      _isForeground = true;
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached ||
        state == AppLifecycleState.hidden) {
      _isForeground = false;
    }

    final eventType = switch (state) {
      AppLifecycleState.resumed => DiagnosticEventTypes.appResumed,
      AppLifecycleState.paused => DiagnosticEventTypes.appPaused,
      AppLifecycleState.inactive => DiagnosticEventTypes.appInactive,
      AppLifecycleState.detached => DiagnosticEventTypes.appDetached,
      AppLifecycleState.hidden => DiagnosticEventTypes.appHidden,
    };

    try {
      _onLifecycleEvent(eventType, <String, dynamic>{
        'state': state.name,
        if (previous != null) 'previous_state': previous.name,
        'foreground': _isForeground,
        if (wasForeground != _isForeground)
          'transition': _isForeground ? 'foreground' : 'background',
      });
    } catch (error) {
      _logger.warning(
        'LifecycleCollector',
        'Lifecycle callback failed.',
        error: error,
      );
    }
  }
}
