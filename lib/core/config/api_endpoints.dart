/// API Endpoints
///
/// Centralized API endpoint constants for consistent usage across the app.
///
/// ## Usage:
/// ```dart
/// final loginUrl = ApiEndpoints.login;
/// final response = await dio.post(ApiEndpoints.login, data: credentials);
/// ```
library;

/// API endpoint paths (without base URL).
class ApiEndpoints {
  ApiEndpoints._();

  // ─────────────────────────────────────────────────────────────────────────
  // Authentication
  // ─────────────────────────────────────────────────────────────────────────

  /// Login endpoint
  static const String login = '/auth/login';

  /// Refresh token endpoint
  static const String refreshToken = '/auth/refresh';

  /// Logout endpoint
  static const String logout = '/auth/logout';

  /// Register endpoint
  static const String register = '/auth/register';

  // ─────────────────────────────────────────────────────────────────────────
  // SSO
  // ─────────────────────────────────────────────────────────────────────────

  /// SSO token exchange endpoint
  static const String ssoToken = '/sso/token';

  /// SSO authorize endpoint
  static const String ssoAuthorize = '/sso/authorize';

  // ─────────────────────────────────────────────────────────────────────────
  // User / Profile
  // ─────────────────────────────────────────────────────────────────────────

  /// Get current user profile
  static const String profile = '/user/profile';

  /// Update user profile
  static const String updateProfile = '/user/profile';

  // ─────────────────────────────────────────────────────────────────────────
  // Device / Notifications
  // ─────────────────────────────────────────────────────────────────────────

  /// Register device for push notifications
  static const String registerDevice = '/device/register';

  /// Unregister device from push notifications
  static const String unregisterDevice = '/device/unregister';

  // ─────────────────────────────────────────────────────────────────────────
  // Paths that skip authentication
  // ─────────────────────────────────────────────────────────────────────────

  /// Endpoints that don't require authentication token
  static const List<String> publicPaths = [
    login,
    register,
    refreshToken,
    ssoToken,
    ssoAuthorize,
  ];

  /// Check if a path should skip authentication
  static bool shouldSkipAuth(String path) {
    return publicPaths.any((publicPath) => path.contains(publicPath));
  }
}
