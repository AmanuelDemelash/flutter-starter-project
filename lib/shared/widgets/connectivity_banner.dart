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

import 'package:twof_starter_flutter/core/di/injection.dart';
import 'package:twof_starter_flutter/core/network/network_info.dart';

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
    _subscription =
        getIt<NetworkInfo>().onConnectivityChanged.listen((connected) {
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
