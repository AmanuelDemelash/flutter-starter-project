/// Environment Configuration
///
/// Loads configuration from JSON env files and .env fallback.
///
/// ## Usage:
/// ```dart
/// await Environment.load();
/// final url = Environment.baseUrl;
/// final loggingEnabled = Environment.enableLogging;
/// ```
///
/// ## Environment Files:
/// - `env/dev.json` - Development environment
/// - `env/staging.json` - Staging environment
/// - `env/prod.json` - Production environment
/// - `.env` - Fallback for local overrides
library;

import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:twof_starter_flutter/core/config/flavor_config.dart';

/// Environment configuration loaded from JSON and dotenv files.
class Environment {
  Environment._();

  static late String baseUrl;
  static late bool enableLogging;
  static late int timeoutMs;

  // Feature flags
  static late bool featureFlagSso;
  static late bool featureFlagAnalytics;
  static late bool featureFlagPush;
  static late bool featureFlagBackgroundTasks;

  /// Load environment configuration.
  ///
  /// Call this at app startup before using any Environment values.
  /// Uses flavor to determine which JSON file to load.
  static Future<void> load({Flavor? flavor}) async {
    // Try to load .env file (optional fallback)
    try {
      await dotenv.load();
    } catch (_) {
      // .env file is optional
    }

    // Determine which JSON file to load based on flavor
    final envFileName = _getEnvFileName(flavor ?? FlavorConfig.appFlavor);

    try {
      final jsonString = await rootBundle.loadString(envFileName);
      final json = jsonDecode(jsonString) as Map<String, dynamic>;

      baseUrl =
          json['API_BASE_URL'] as String? ?? dotenv.env['API_BASE_URL'] ?? '';
      enableLogging = _parseBool(json['ENABLE_LOGGING']) ??
          _parseBool(dotenv.env['ENABLE_LOGGING']) ??
          true;
      timeoutMs = _parseInt(json['TIMEOUT_MS']) ??
          _parseInt(dotenv.env['TIMEOUT_MS']) ??
          30000;

      // Feature flags
      featureFlagSso = _parseBool(json['FEATURE_FLAG_SSO']) ?? true;
      featureFlagAnalytics = _parseBool(json['FEATURE_FLAG_ANALYTICS']) ?? true;
      featureFlagPush = _parseBool(json['FEATURE_FLAG_PUSH']) ?? true;
      featureFlagBackgroundTasks =
          _parseBool(json['FEATURE_FLAG_BACKGROUND_TASKS']) ?? true;
    } catch (_) {
      // Fallback to dotenv only
      baseUrl = dotenv.env['API_BASE_URL'] ?? '';
      enableLogging = _parseBool(dotenv.env['ENABLE_LOGGING']) ?? true;
      timeoutMs = _parseInt(dotenv.env['TIMEOUT_MS']) ?? 30000;
      featureFlagSso = true;
      featureFlagAnalytics = true;
      featureFlagPush = true;
      featureFlagBackgroundTasks = true;
    }
  }

  static String _getEnvFileName(Flavor? flavor) {
    switch (flavor) {
      case Flavor.dev:
        return 'env/dev.json';
      case Flavor.staging:
        return 'env/staging.json';
      case Flavor.prod:
        return 'env/prod.json';
      case null:
        return 'env/dev.json';
    }
  }

  static bool? _parseBool(dynamic value) {
    if (value == null) return null;
    if (value is bool) return value;
    if (value is String) return value.toLowerCase() == 'true';
    return null;
  }

  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}
