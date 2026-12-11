/// Device Info Service
///
/// Provides device and app information using device_info_plus and package_info_plus.
/// Useful for analytics, support tickets, and debugging.
///
/// ## Usage:
/// ```dart
/// final deviceInfo = DeviceInfoService();
///
/// // Initialize (call once at app startup)
/// await deviceInfo.init();
///
/// // Access device info
/// print('Device ID: ${deviceInfo.deviceId}');
/// print('Device Model: ${deviceInfo.deviceModel}');
/// print('OS Version: ${deviceInfo.osVersion}');
/// print('Platform: ${deviceInfo.platform}');
///
/// // Access app info
/// print('App Version: ${deviceInfo.appVersion}');
/// print('Build Number: ${deviceInfo.buildNumber}');
/// print('Package Name: ${deviceInfo.packageName}');
///
/// // Get all info as map (useful for analytics/crash reporting)
/// final info = deviceInfo.toMap();
/// analytics.setUserProperties(info);
/// ```
library;

import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Service for accessing device and app information.
class DeviceInfoService {
  DeviceInfoService({
    DeviceInfoPlugin? deviceInfoPlugin,
  }) : _deviceInfoPlugin = deviceInfoPlugin ?? DeviceInfoPlugin();

  final DeviceInfoPlugin _deviceInfoPlugin;

  // Device info
  String _deviceId = '';
  String _deviceModel = '';
  String _osVersion = '';
  String _platform = '';
  String _manufacturer = '';

  // App info
  String _appVersion = '';
  String _buildNumber = '';
  String _packageName = '';
  String _appName = '';

  bool _isInitialized = false;

  /// Whether the service has been initialized
  bool get isInitialized => _isInitialized;

  // ─────────────────────────────────────────────────────────────────────────
  // Device Info Getters
  // ─────────────────────────────────────────────────────────────────────────

  /// Unique device identifier
  String get deviceId => _deviceId;

  /// Device model (e.g., "iPhone 14 Pro", "SM-G991B")
  String get deviceModel => _deviceModel;

  /// OS version (e.g., "16.5", "13")
  String get osVersion => _osVersion;

  /// Platform (e.g., "iOS", "Android")
  String get platform => _platform;

  /// Device manufacturer (e.g., "Apple", "Samsung")
  String get manufacturer => _manufacturer;

  // ─────────────────────────────────────────────────────────────────────────
  // App Info Getters
  // ─────────────────────────────────────────────────────────────────────────

  /// App version (e.g., "1.0.0")
  String get appVersion => _appVersion;

  /// Build number (e.g., "1", "42")
  String get buildNumber => _buildNumber;

  /// Package name (e.g., "com.example.app")
  String get packageName => _packageName;

  /// App name
  String get appName => _appName;

  /// Full version string (e.g., "1.0.0+42")
  String get fullVersion => '$_appVersion+$_buildNumber';

  // ─────────────────────────────────────────────────────────────────────────
  // Initialization
  // ─────────────────────────────────────────────────────────────────────────

  /// Initialize the service. Call once at app startup.
  Future<void> init() async {
    if (_isInitialized) return;

    await Future.wait([
      _loadDeviceInfo(),
      _loadPackageInfo(),
    ]);

    _isInitialized = true;
  }

  Future<void> _loadDeviceInfo() async {
    try {
      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfoPlugin.androidInfo;
        _deviceId = androidInfo.id;
        _deviceModel = androidInfo.model;
        _osVersion = androidInfo.version.release;
        _platform = 'Android';
        _manufacturer = androidInfo.manufacturer;
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfoPlugin.iosInfo;
        _deviceId = iosInfo.identifierForVendor ?? '';
        _deviceModel = iosInfo.utsname.machine;
        _osVersion = iosInfo.systemVersion;
        _platform = 'iOS';
        _manufacturer = 'Apple';
      }
    } catch (_) {
      // Fallback values already set
    }
  }

  Future<void> _loadPackageInfo() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      _appVersion = packageInfo.version;
      _buildNumber = packageInfo.buildNumber;
      _packageName = packageInfo.packageName;
      _appName = packageInfo.appName;
    } catch (_) {
      // Fallback values already set
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Utility
  // ─────────────────────────────────────────────────────────────────────────

  /// Convert all info to a map (useful for analytics)
  Map<String, String> toMap() => {
        'device_id': _deviceId,
        'device_model': _deviceModel,
        'os_version': _osVersion,
        'platform': _platform,
        'manufacturer': _manufacturer,
        'app_version': _appVersion,
        'build_number': _buildNumber,
        'package_name': _packageName,
        'app_name': _appName,
      };

  @override
  String toString() =>
      'DeviceInfoService(device: $_deviceModel, os: $_platform $_osVersion, app: $_appVersion+$_buildNumber)';
}
