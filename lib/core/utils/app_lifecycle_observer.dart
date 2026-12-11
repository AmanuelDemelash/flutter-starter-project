/// App Lifecycle Observer
///
/// Monitors app lifecycle events (foreground, background, paused, etc.).
/// Useful for refreshing tokens, pausing/resuming streams, reconnecting
/// WebSocket, or saving state when the app goes to background.
///
/// ## Usage:
/// ```dart
/// // Register in main.dart or DI
/// final observer = AppLifecycleObserver(
///   onResumed: () {
///     // App came to foreground - refresh data, reconnect, etc.
///     getIt<WebSocketService>().reconnect();
///     getIt<AppLogger>().info('App resumed');
///   },
///   onPaused: () {
///     // App went to background - save state, pause streams, etc.
///     getIt<AppLogger>().info('App paused');
///   },
/// );
///
/// WidgetsBinding.instance.addObserver(observer);
/// ```
///
/// ## Dispose:
/// ```dart
/// WidgetsBinding.instance.removeObserver(observer);
/// ```
library;

import 'package:flutter/widgets.dart';

/// Observes app lifecycle changes and triggers callbacks.
class AppLifecycleObserver extends WidgetsBindingObserver {
  AppLifecycleObserver({
    this.onResumed,
    this.onInactive,
    this.onPaused,
    this.onDetached,
    this.onHidden,
  });

  /// Called when app returns to foreground (visible and responding to input).
  final VoidCallback? onResumed;

  /// Called when app is inactive (e.g., phone call, split screen).
  final VoidCallback? onInactive;

  /// Called when app goes to background.
  final VoidCallback? onPaused;

  /// Called when app is about to be terminated.
  final VoidCallback? onDetached;

  /// Called when app is hidden (e.g., another app covers it).
  final VoidCallback? onHidden;

  AppLifecycleState? _lastState;

  /// The last known lifecycle state.
  AppLifecycleState? get lastState => _lastState;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lastState = state;

    switch (state) {
      case AppLifecycleState.resumed:
        onResumed?.call();
      case AppLifecycleState.inactive:
        onInactive?.call();
      case AppLifecycleState.paused:
        onPaused?.call();
      case AppLifecycleState.detached:
        onDetached?.call();
      case AppLifecycleState.hidden:
        onHidden?.call();
    }
  }

  /// Attach this observer to the Flutter binding.
  void attach() {
    WidgetsBinding.instance.addObserver(this);
  }

  /// Detach this observer from the Flutter binding.
  void detach() {
    WidgetsBinding.instance.removeObserver(this);
  }
}
