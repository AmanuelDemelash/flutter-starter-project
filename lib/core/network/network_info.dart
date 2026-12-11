/// Network Info
///
/// Provides network connectivity information.
/// Uses connectivity_plus to check if device is online.
///
/// ## Usage:
/// ```dart
/// final networkInfo = NetworkInfoImpl();
///
/// // Check connectivity
/// final isOnline = await networkInfo.isConnected;
/// if (!isOnline) {
///   showNoInternetDialog();
/// }
///
/// // Listen to connectivity changes
/// networkInfo.onConnectivityChanged.listen((isConnected) {
///   if (isConnected) {
///     syncData();
///   }
/// });
/// ```
library;

import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';

/// Abstract interface for network info.
abstract class NetworkInfo {
  /// Check if device is connected to internet
  Future<bool> get isConnected;

  /// Stream of connectivity changes
  Stream<bool> get onConnectivityChanged;
}

/// Implementation using connectivity_plus
class NetworkInfoImpl implements NetworkInfo {
  NetworkInfoImpl({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return _isConnected(result);
  }

  @override
  Stream<bool> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged.map(_isConnected);
  }

  bool _isConnected(List<ConnectivityResult> results) {
    // Returns true if any connection type is available (not none)
    return results.isNotEmpty &&
        !results.every((result) => result == ConnectivityResult.none);
  }
}
