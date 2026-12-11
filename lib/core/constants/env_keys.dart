/// Environment Keys
///
/// Keys used for reading environment configuration from JSON or .env files.
///
/// ## Usage:
/// ```dart
/// final baseUrl = json[EnvKeys.apiBaseUrl];
/// final logging = dotenv.env[EnvKeys.enableLogging];
/// ```
library;

/// Environment configuration keys
class EnvKeys {
  EnvKeys._();

  // ─────────────────────────────────────────────────────────────────────────
  // API Configuration
  // ─────────────────────────────────────────────────────────────────────────

  /// API base URL
  static const String apiBaseUrl = 'API_BASE_URL';

  /// WebSocket URL
  static const String webSocketUrl = 'WEB_SOCKET_URL';

  /// API timeout in milliseconds
  static const String timeoutMs = 'TIMEOUT_MS';

  // ─────────────────────────────────────────────────────────────────────────
  // Logging & Debug
  // ─────────────────────────────────────────────────────────────────────────

  /// Enable logging
  static const String enableLogging = 'ENABLE_LOGGING';

  // ─────────────────────────────────────────────────────────────────────────
  // Feature Flags
  // ─────────────────────────────────────────────────────────────────────────

  /// Enable SSO feature
  static const String featureFlagSso = 'FEATURE_FLAG_SSO';

  /// Enable analytics feature
  static const String featureFlagAnalytics = 'FEATURE_FLAG_ANALYTICS';

  /// Enable push notifications feature
  static const String featureFlagPush = 'FEATURE_FLAG_PUSH';

  /// Enable background tasks feature
  static const String featureFlagBackgroundTasks =
      'FEATURE_FLAG_BACKGROUND_TASKS';

  // ─────────────────────────────────────────────────────────────────────────
  // Firebase (if not using google-services.json)
  // ─────────────────────────────────────────────────────────────────────────

  /// Firebase API key (optional, usually in google-services.json)
  static const String firebaseApiKey = 'FIREBASE_API_KEY';

  /// Firebase project ID (optional)
  static const String firebaseProjectId = 'FIREBASE_PROJECT_ID';
}
