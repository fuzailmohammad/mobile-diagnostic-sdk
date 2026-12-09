import 'package:flutter/widgets.dart';

import '../utils/network_utils.dart';

/// Callback invoked when a route transition occurs.
typedef NavigationTransitionCallback =
    void Function({
      required String transitionType,
      String? currentRoute,
      String? previousRoute,
    });

/// Collects privacy-safe route transitions (route names only, never widget text
/// or form inputs).
class NavigationCollector {
  /// Creates a [NavigationCollector].
  NavigationCollector({NavigationTransitionCallback? onTransition})
    : _onTransition = onTransition;

  NavigationTransitionCallback? _onTransition;
  String? _currentRoute;
  String? _previousRoute;
  bool _enabled = true;

  /// Currently active sanitized route name, if any.
  String? get currentRoute => _currentRoute;

  /// Previously active sanitized route name, if any.
  String? get previousRoute => _previousRoute;

  /// Updates the transition listener.
  void setOnTransition(NavigationTransitionCallback? callback) {
    _onTransition = callback;
  }

  /// Enables or disables transition reporting while still tracking current route.
  void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  /// Creates a [NavigatorObserver] bound to this collector.
  DiagnosticNavigatorObserver createObserver() =>
      DiagnosticNavigatorObserver._(this);

  /// Records a route transition manually (useful for custom routers).
  void recordTransition({
    required String transitionType,
    String? toRoute,
    String? fromRoute,
  }) {
    final sanitizedTo = _sanitizeRouteName(toRoute);
    final sanitizedFrom = _sanitizeRouteName(fromRoute) ?? _currentRoute;

    if (sanitizedTo != null) {
      _previousRoute = sanitizedFrom;
      _currentRoute = sanitizedTo;
    }

    if (_enabled) {
      _onTransition?.call(
        transitionType: transitionType,
        currentRoute: _currentRoute,
        previousRoute: _previousRoute,
      );
    }
  }

  void _handlePush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    recordTransition(
      transitionType: 'push',
      toRoute: _extractRouteName(route),
      fromRoute: previousRoute != null
          ? _extractRouteName(previousRoute)
          : _currentRoute,
    );
  }

  void _handlePop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final poppedName = _extractRouteName(route);
    final restoredName = previousRoute != null
        ? _extractRouteName(previousRoute)
        : _previousRoute;
    _previousRoute = poppedName ?? _currentRoute;
    _currentRoute = restoredName;

    if (_enabled) {
      _onTransition?.call(
        transitionType: 'pop',
        currentRoute: _currentRoute,
        previousRoute: _previousRoute,
      );
    }
  }

  void _handleReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    recordTransition(
      transitionType: 'replace',
      toRoute: newRoute != null ? _extractRouteName(newRoute) : null,
      fromRoute: oldRoute != null ? _extractRouteName(oldRoute) : _currentRoute,
    );
  }

  void _handleRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final removedName = _extractRouteName(route);
    final remainingName = previousRoute != null
        ? _extractRouteName(previousRoute)
        : _previousRoute;
    if (_currentRoute == removedName) {
      _previousRoute = removedName;
      _currentRoute = remainingName;
    }
    if (_enabled) {
      _onTransition?.call(
        transitionType: 'remove',
        currentRoute: _currentRoute,
        previousRoute: removedName,
      );
    }
  }

  String? _extractRouteName(Route<dynamic> route) {
    final name = route.settings.name;
    if (name != null && name.trim().isNotEmpty) {
      return _sanitizeRouteName(name);
    }
    return route.runtimeType.toString();
  }

  String? _sanitizeRouteName(String? rawName) {
    if (rawName == null) {
      return null;
    }
    final trimmed = rawName.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    if (trimmed.contains('?') || trimmed.contains('#')) {
      return NetworkUtils.sanitizeUrl(trimmed, redactAllQueryValues: true);
    }
    return trimmed;
  }
}

/// Public [NavigatorObserver] compatible with standard Flutter [Navigator]
/// and GoRouter (`observers: [diagnostics.addNavigatorObserver()]`).
class DiagnosticNavigatorObserver extends NavigatorObserver {
  DiagnosticNavigatorObserver._(this._collector);

  final NavigationCollector _collector;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _collector._handlePush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    _collector._handlePop(route, previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    _collector._handleReplace(newRoute: newRoute, oldRoute: oldRoute);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    _collector._handleRemove(route, previousRoute);
  }
}
