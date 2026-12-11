/// Foreground Notification Service
///
/// Manages long-running foreground services using flutter_background_service.
/// Useful for location tracking, music playback, or any task requiring
/// continuous execution while app is in background.
///
/// ## Usage:
/// ```dart
/// final foregroundService = getIt<ForegroundNotificationService>();
///
/// // Initialize (call once at app startup)
/// await foregroundService.initialize();
///
/// // Start foreground service
/// await foregroundService.start();
///
/// // Check if running
/// final isRunning = await foregroundService.isRunning;
///
/// // Stop foreground service
/// await foregroundService.stop();
///
/// // Send data to service
/// foregroundService.invoke('updateLocation', {'lat': 0.0, 'lng': 0.0});
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file
/// 2. Remove `flutter_background_service` from pubspec.yaml
/// 3. Remove ForegroundNotificationService registration from injection.dart
library;

import 'dart:async';
import 'dart:ui';

import 'package:flutter_background_service/flutter_background_service.dart';

import 'package:flutter_starter_app/core/logging/app_logger.dart';

/// Service for managing foreground services.
class ForegroundNotificationService {
  ForegroundNotificationService({AppLogger? logger})
      : _logger = logger ?? AppLogger();

  final AppLogger _logger;
  final FlutterBackgroundService _service = FlutterBackgroundService();

  // ─────────────────────────────────────────────────────────────────────────
  // Initialization
  // ─────────────────────────────────────────────────────────────────────────

  /// Initialize the foreground service.
  /// Call this once at app startup.
  Future<void> initialize() async {
    await _service.configure(
      androidConfiguration: AndroidConfiguration(
        onStart: onStart,
        autoStart: false,
        isForegroundMode: true,
        notificationChannelId: 'foreground_service',
        initialNotificationTitle: 'Flutter Starter App',
        initialNotificationContent: 'Running in background',
        foregroundServiceNotificationId: 888,
      ),
      iosConfiguration: IosConfiguration(
        autoStart: false,
        onForeground: onStart,
        onBackground: onIosBackground,
      ),
    );
    _logger.info('ForegroundNotificationService initialized');
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Service Control
  // ─────────────────────────────────────────────────────────────────────────

  /// Start the foreground service.
  Future<void> start() async {
    await _service.startService();
    _logger.info('Foreground service started');
  }

  /// Stop the foreground service.
  Future<void> stop() async {
    _service.invoke('stopService');
    _logger.info('Foreground service stopped');
  }

  /// Check if service is running.
  Future<bool> get isRunning => _service.isRunning();

  // ─────────────────────────────────────────────────────────────────────────
  // Communication
  // ─────────────────────────────────────────────────────────────────────────

  /// Send a command to the service.
  void invoke(String method, [Map<String, dynamic>? args]) {
    _service.invoke(method, args);
  }

  /// Listen to updates from the service.
  Stream<Map<String, dynamic>?> on(String method) {
    return _service.on(method);
  }
}

/// Entry point for the foreground service.
/// Must be a top-level function.
@pragma('vm:entry-point')
Future<void> onStart(ServiceInstance service) async {
  // For Android, ensure we're in foreground mode
  DartPluginRegistrant.ensureInitialized();

  if (service is AndroidServiceInstance) {
    service.on('setAsForeground').listen((event) {
      service.setAsForegroundService();
    });

    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
    });
  }

  service.on('stopService').listen((event) {
    service.stopSelf();
  });

  // Your service logic here
  // Example: periodic location updates
  Timer.periodic(const Duration(seconds: 10), (timer) {
    // Do background work
    // Example: Get location and send to server

    // Update notification (Android only)
    if (service is AndroidServiceInstance) {
      service.setForegroundNotificationInfo(
        title: 'Flutter Starter App',
        content: 'Last update: ${DateTime.now()}',
      );
    }

    // Send data back to main app
    service.invoke('update', {
      'timestamp': DateTime.now().toIso8601String(),
    });
  });
}

/// iOS background handler.
@pragma('vm:entry-point')
Future<bool> onIosBackground(ServiceInstance service) async {
  // iOS background execution is limited
  // Only certain types of tasks are allowed
  return true;
}
