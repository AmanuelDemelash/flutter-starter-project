/// Analytics Service
///
/// Wrapper around Firebase Analytics for tracking user events.
/// Provides a clean API and can be easily replaced with other providers.
///
/// ## Usage:
/// ```dart
/// final analytics = getIt<AnalyticsService>();
///
/// // Log custom event
/// await analytics.logEvent('button_clicked', {'button_id': 'submit'});
///
/// // Log screen view
/// await analytics.logScreenView('HomeScreen');
///
/// // Log login
/// await analytics.logLogin(method: 'email');
///
/// // Set user properties
/// await analytics.setUserProperty('subscription', 'premium');
///
/// // Set user ID (for cross-device tracking)
/// await analytics.setUserId('user_123');
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file and services/analytics folder
/// 2. Remove `firebase_analytics` from pubspec.yaml
/// 3. Remove AnalyticsService registration from injection.dart
/// 4. Remove analytics initialization from main.dart
library;

import 'package:firebase_analytics/firebase_analytics.dart';

import 'package:twof_starter_flutter/core/logging/app_logger.dart';

/// Service for tracking analytics events.
class AnalyticsService {
  AnalyticsService({
    FirebaseAnalytics? analytics,
    AppLogger? logger,
  })  : _analytics = analytics ?? FirebaseAnalytics.instance,
        _logger = logger ?? AppLogger();

  final FirebaseAnalytics _analytics;
  final AppLogger _logger;

  /// Get analytics observer for navigation tracking
  FirebaseAnalyticsObserver get observer =>
      FirebaseAnalyticsObserver(analytics: _analytics);

  // ─────────────────────────────────────────────────────────────────────────
  // Events
  // ─────────────────────────────────────────────────────────────────────────

  /// Log a custom event
  Future<void> logEvent(String name, [Map<String, Object>? parameters]) async {
    try {
      await _analytics.logEvent(
        name: name,
        parameters: parameters,
      );
      _logger.debug('Analytics: $name ${parameters ?? ''}');
    } catch (e) {
      _logger.error('Failed to log analytics event', e);
    }
  }

  /// Log screen view
  Future<void> logScreenView(String screenName, {String? screenClass}) async {
    try {
      await _analytics.logScreenView(
        screenName: screenName,
        screenClass: screenClass,
      );
      _logger.debug('Analytics: screen_view $screenName');
    } catch (e) {
      _logger.error('Failed to log screen view', e);
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Standard Events
  // ─────────────────────────────────────────────────────────────────────────

  /// Log login event
  Future<void> logLogin({String? method}) async {
    await _analytics.logLogin(loginMethod: method);
  }

  /// Log sign up event
  Future<void> logSignUp({String method = 'unknown'}) async {
    await _analytics.logSignUp(signUpMethod: method);
  }

  /// Log app open event
  Future<void> logAppOpen() async {
    await _analytics.logAppOpen();
  }

  /// Log share event
  Future<void> logShare({
    required String contentType,
    required String itemId,
    String method = 'unknown',
  }) async {
    await _analytics.logShare(
      contentType: contentType,
      itemId: itemId,
      method: method,
    );
  }

  /// Log search event
  Future<void> logSearch(String searchTerm) async {
    await _analytics.logSearch(searchTerm: searchTerm);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // User Properties
  // ─────────────────────────────────────────────────────────────────────────

  /// Set user ID for cross-device tracking
  Future<void> setUserId(String? userId) async {
    try {
      await _analytics.setUserId(id: userId);
    } catch (e) {
      _logger.error('Failed to set user ID', e);
    }
  }

  /// Set a user property
  Future<void> setUserProperty(String name, String? value) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
    } catch (e) {
      _logger.error('Failed to set user property', e);
    }
  }

  /// Set multiple user properties
  Future<void> setUserProperties(Map<String, String?> properties) async {
    for (final entry in properties.entries) {
      await setUserProperty(entry.key, entry.value);
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Configuration
  // ─────────────────────────────────────────────────────────────────────────

  /// Enable or disable analytics collection
  Future<void> setAnalyticsCollectionEnabled(bool enabled) async {
    await _analytics.setAnalyticsCollectionEnabled(enabled);
  }

  /// Reset analytics data
  Future<void> resetAnalyticsData() async {
    await _analytics.resetAnalyticsData();
  }
}
