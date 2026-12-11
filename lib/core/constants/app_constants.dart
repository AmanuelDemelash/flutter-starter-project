/// App Constants
///
/// Application-wide constants that don't change based on environment.
///
/// ## Usage:
/// ```dart
/// final timeout = Duration(milliseconds: AppConstants.defaultTimeout);
/// final pageSize = AppConstants.defaultPageSize;
/// ```
library;

/// Application constants
class AppConstants {
  AppConstants._();

  // ─────────────────────────────────────────────────────────────────────────
  // App Info
  // ─────────────────────────────────────────────────────────────────────────

  /// Application name
  static const String appName = 'Flutter Starter App';

  /// Support email
  static const String supportEmail = 'support@example.com';

  /// Privacy policy URL
  static const String privacyPolicyUrl = 'https://example.com/privacy';

  /// Terms of service URL
  static const String termsOfServiceUrl = 'https://example.com/terms';

  // ─────────────────────────────────────────────────────────────────────────
  // Networking
  // ─────────────────────────────────────────────────────────────────────────

  /// Default API timeout in milliseconds
  static const int defaultTimeout = 30000;

  /// Default connection timeout in milliseconds
  static const int connectTimeout = 15000;

  /// Default receive timeout in milliseconds
  static const int receiveTimeout = 30000;

  // ─────────────────────────────────────────────────────────────────────────
  // Pagination
  // ─────────────────────────────────────────────────────────────────────────

  /// Default page size for paginated requests
  static const int defaultPageSize = 20;

  /// Maximum page size
  static const int maxPageSize = 100;

  // ─────────────────────────────────────────────────────────────────────────
  // Storage Keys
  // ─────────────────────────────────────────────────────────────────────────

  /// Key for storing access token
  static const String accessTokenKey = 'access_token';

  /// Key for storing refresh token
  static const String refreshTokenKey = 'refresh_token';

  /// Key for storing user data
  static const String userDataKey = 'user_data';

  /// Key for storing locale preference
  static const String localeKey = 'locale';

  /// Key for storing theme preference
  static const String themeKey = 'theme';

  /// Key for storing onboarding completion status
  static const String onboardingCompleteKey = 'onboarding_complete';

  // ─────────────────────────────────────────────────────────────────────────
  // UI Constants
  // ─────────────────────────────────────────────────────────────────────────

  /// Default animation duration
  static const Duration animationDuration = Duration(milliseconds: 300);

  /// Default debounce duration for search
  static const Duration debounceDuration = Duration(milliseconds: 500);

  /// Splash screen duration
  static const Duration splashDuration = Duration(seconds: 2);

  // ─────────────────────────────────────────────────────────────────────────
  // Validation
  // ─────────────────────────────────────────────────────────────────────────

  /// Minimum password length
  static const int minPasswordLength = 8;

  /// Maximum password length
  static const int maxPasswordLength = 128;

  /// Phone number length (adjust for your region)
  static const int phoneNumberLength = 10;

  /// OTP length
  static const int otpLength = 6;

  // ─────────────────────────────────────────────────────────────────────────
  // Background Tasks
  // ─────────────────────────────────────────────────────────────────────────

  /// Sync task identifier
  static const String syncTaskId = 'com.example.flutter_starter_app.sync';

  /// Background sync interval
  static const Duration backgroundSyncInterval = Duration(hours: 6);
}
