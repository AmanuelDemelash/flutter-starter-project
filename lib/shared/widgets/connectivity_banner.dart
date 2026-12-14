/// Connectivity Banner
///
/// Global banner that shows when the device loses internet connection.
/// Wraps your app content and automatically shows/hides the banner.
///
/// ## Usage:
/// ```dart
/// // Wrap your main content (e.g., in app.dart builder)
/// ConnectivityBanner(
///   child: child,
/// )
///
/// // With custom message
/// ConnectivityBanner(
///   message: 'You are offline',
///   child: child,
/// )
/// ```
library;

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:flutter_starter_app/core/di/injection.dart';
import 'package:flutter_starter_app/core/network/network_info.dart';

/// Banner that shows when device is offline.
class ConnectivityBanner extends StatefulWidget {
  const ConnectivityBanner({
    super.key,
    required this.child,
    this.message = 'No internet connection',
  });

  final Widget child;
  final String message;

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  late final StreamSubscription<bool> _subscription;
  bool _isConnected = true;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    _subscription = getIt<NetworkInfo>().onConnectivityChanged.listen((
      connected,
    ) {
      if (mounted) {
        setState(() => _isConnected = connected);
      }
    });
  }

  Future<void> _checkConnectivity() async {
    final connected = await getIt<NetworkInfo>().isConnected;
    if (mounted) {
      setState(() => _isConnected = connected);
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: _isConnected ? 0 : 32,
          child: _isConnected
              ? const SizedBox.shrink()
              : Material(
                  child: Container(
                    width: double.infinity,
                    color: Colors.red.shade700,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    child: Text(
                      widget.message,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
        ),
        Expanded(child: widget.child),
      ],
    );
  }
}

/// A widget that wraps any page or widget and triggers [onReconnect] when
/// internet connectivity is restored after being offline.
///
/// Useful for automatically refreshing data, refetching queries, or syncing
/// state when the device regains connection.
///
/// ## Usage:
/// ```dart
/// OnReconnect(
///   onReconnect: () {
///     context.read<MyBloc>().add(FetchData());
///   },
///   child: Scaffold(...),
/// )
/// ```
class OnReconnect extends StatefulWidget {
  const OnReconnect({
    super.key,
    required this.child,
    required this.onReconnect,
    this.networkInfo,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  /// Callback executed when internet connectivity is re-established.
  final VoidCallback onReconnect;

  /// Optional [NetworkInfo] instance (useful for testing or custom overrides).
  /// Defaults to `getIt<NetworkInfo>()`.
  final NetworkInfo? networkInfo;

  @override
  State<OnReconnect> createState() => _OnReconnectState();
}

class _OnReconnectState extends State<OnReconnect> {
  late NetworkInfo _networkInfo;
  StreamSubscription<bool>? _subscription;
  bool _wasDisconnected = false;
  bool? _lastKnownState;

  @override
  void initState() {
    super.initState();
    _networkInfo = widget.networkInfo ?? getIt<NetworkInfo>();
    _initConnectivity();
    _subscription = _networkInfo.onConnectivityChanged.listen(
      _handleConnectivityChanged,
    );
  }

  @override
  void didUpdateWidget(covariant OnReconnect oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.networkInfo != oldWidget.networkInfo &&
        widget.networkInfo != null) {
      _subscription?.cancel();
      _networkInfo = widget.networkInfo!;
      _lastKnownState = null;
      _initConnectivity();
      _subscription = _networkInfo.onConnectivityChanged.listen(
        _handleConnectivityChanged,
      );
    }
  }

  Future<void> _initConnectivity() async {
    final connected = await _networkInfo.isConnected;
    if (!mounted) return;

    // Only set if the stream hasn't already emitted a newer value
    if (_lastKnownState == null) {
      _lastKnownState = connected;
      if (!connected) {
        _wasDisconnected = true;
      }
    }
  }

  void _handleConnectivityChanged(bool connected) {
    if (!mounted) return;

    final wasOffline = _wasDisconnected || _lastKnownState == false;
    _lastKnownState = connected;

    if (!connected) {
      _wasDisconnected = true;
    } else if (wasOffline) {
      _wasDisconnected = false;
      widget.onReconnect();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
