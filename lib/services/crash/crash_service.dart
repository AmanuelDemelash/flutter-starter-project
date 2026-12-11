/// Crash Service
///
/// Wrapper around Firebase Crashlytics for error tracking.
/// Records non-fatal errors, fatal crashes, and custom logs.
///
/// ## Usage:
/// ```dart
/// final crashService = getIt<CrashService>();
///
/// // Record non-fatal error
/// try {
///   await riskyOperation();
/// } catch (e, stack) {
///   await crashService.recordError(e, stack, reason: 'Failed to sync data');
/// }
///
/// // Record fatal error (usually in runZonedGuarded)
/// await crashService.recordFatalError(error, stack);
///
/// // Log custom message (shows in Crashlytics logs)
/// crashService.log('User attempted payment');
///
/// // Set user identifier
/// await crashService.setUserIdentifier('user_123');
///
/// // Set custom keys
/// await crashService.setCustomKey('subscription', 'premium');
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file and services/crash folder
/// 2. Remove `firebase_crashlytics` from pubspec.yaml
/// 3. Remove CrashService registration from injection.dart
/// 4. Remove crashlytics setup from main.dart
library;

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

import 'package:twof_starter_flutter/core/logging/app_logger.dart';

/// Service for crash reporting and error tracking.
class CrashService {
  CrashService({
    FirebaseCrashlytics? crashlytics,
    AppLogger? logger,
  })  : _crashlytics = crashlytics ?? FirebaseCrashlytics.instance,
        _logger = logger ?? AppLogger();

  final FirebaseCrashlytics _crashlytics;
  final AppLogger _logger;

  // ─────────────────────────────────────────────────────────────────────────
  // Initialization
  // ─────────────────────────────────────────────────────────────────────────

  /// Initialize Crashlytics with Flutter error handling.
  /// Call this after Firebase.initializeApp() in main.dart.
  Future<void> initialize() async {
    // Catch Flutter framework errors
    FlutterError.onError = _crashlytics.recordFlutterFatalError;

    // Catch async errors not caught by Flutter
    PlatformDispatcher.instance.onError = (error, stack) {
      _crashlytics.recordError(error, stack, fatal: true);
      return true;
    };

    _logger.info('CrashService initialized');
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Error Recording
  // ─────────────────────────────────────────────────────────────────────────

  /// Record a non-fatal error
  Future<void> recordError(
    Object error,
    StackTrace? stack, {
    String? reason,
    bool fatal = false,
    Iterable<Object> information = const [],
  }) async {
    try {
      await _crashlytics.recordError(
        error,
        stack,
        reason: reason,
        fatal: fatal,
        information: information,
      );
      _logger.error('Recorded error: $reason', error, stack);
    } catch (e) {
      _logger.error('Failed to record error to Crashlytics', e);
    }
  }

  /// Record a fatal error (app crash)
  Future<void> recordFatalError(Object error, StackTrace? stack) async {
    await recordError(error, stack, fatal: true, reason: 'Fatal error');
  }

  /// Record Flutter error details
  Future<void> recordFlutterError(FlutterErrorDetails details) async {
    await _crashlytics.recordFlutterError(details);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Logging
  // ─────────────────────────────────────────────────────────────────────────

  /// Log a message (visible in Crashlytics logs)
  void log(String message) {
    _crashlytics.log(message);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // User Identification
  // ─────────────────────────────────────────────────────────────────────────

  /// Set user identifier for crash reports
  Future<void> setUserIdentifier(String identifier) async {
    await _crashlytics.setUserIdentifier(identifier);
  }

  /// Clear user identifier (e.g., on logout)
  Future<void> clearUserIdentifier() async {
    await _crashlytics.setUserIdentifier('');
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Custom Keys
  // ─────────────────────────────────────────────────────────────────────────

  /// Set a custom key-value pair for crash reports
  Future<void> setCustomKey(String key, Object value) async {
    await _crashlytics.setCustomKey(key, value);
  }

  /// Set multiple custom keys
  Future<void> setCustomKeys(Map<String, Object> keys) async {
    for (final entry in keys.entries) {
      await setCustomKey(entry.key, entry.value);
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Configuration
  // ─────────────────────────────────────────────────────────────────────────

  /// Enable or disable crash collection
  Future<void> setCrashlyticsCollectionEnabled(bool enabled) async {
    await _crashlytics.setCrashlyticsCollectionEnabled(enabled);
  }

  /// Check if crash collection is enabled
  bool get isCrashlyticsCollectionEnabled =>
      _crashlytics.isCrashlyticsCollectionEnabled;

  /// Force a test crash (for testing only!)
  void crash() {
    _crashlytics.crash();
  }
}
