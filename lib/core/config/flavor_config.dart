/// Flavor Configuration
///
/// Manages app flavors (dev, staging, prod) with environment-specific values.
/// Includes SSO URLs, API base URLs, and other flavor-dependent configuration.
///
/// ## Usage:
/// ```dart
/// // Set flavor at app startup
/// FlavorConfig.appFlavor = Flavor.dev;
///
/// // Access values
/// final baseUrl = FlavorConfig.values.baseUrl;
/// final ssoUrl = FlavorConfig.values.ssoUrl;
/// ```
library;

/// App flavor enum
enum Flavor {
  dev,
  staging,
  prod,
}

/// Flavor configuration manager
class FlavorConfig {
  FlavorConfig._();

  /// Current app flavor (set at startup)
  static Flavor? appFlavor;

  /// Get human-readable flavor name
  static String get flavorName => appFlavor?.name ?? 'unknown';

  /// Get app title based on flavor
  static String get appTitle {
    switch (appFlavor) {
      case Flavor.dev:
        return '2F App (Dev)';
      case Flavor.staging:
        return '2F App (Staging)';
      case Flavor.prod:
        return '2F App';
      case null:
        return '2F App';
    }
  }

  /// Get flavor-specific values
  static FlavorValues get values =>
      _values[appFlavor] ?? FlavorValues.unknown();

  /// Flavor-specific configurations
  static final Map<Flavor, FlavorValues> _values = {
    Flavor.dev: const FlavorValues(
      baseUrl: 'https://api.dev.example.com/',
      webSocketUrl: 'wss://api.dev.example.com/ws',
      ssoUrl:
          'https://sso.dev.example.com/oauth/authorize?client_id=YOUR_CLIENT_ID&redirect_uri=yourapp://auth&scope=openid&response_type=code',
      logoutUrl:
          'https://sso.dev.example.com/logout?post_logout_redirect_uri=yourapp://logout',
      ssoRegister:
          'https://sso.dev.example.com/oauth/authorize?client_id=YOUR_CLIENT_ID&redirect_uri=yourapp://auth&scope=openid&response_type=code&prompt=register',
      editProfileUrl:
          'https://sso.dev.example.com/edit-profile?redirect_uri=yourapp://profile',
      profilePictureBaseUrl: 'https://sso.dev.example.com/assets/profile/',
    ),
    Flavor.staging: const FlavorValues(
      baseUrl: 'https://api.staging.example.com/',
      webSocketUrl: 'wss://api.staging.example.com/ws',
      ssoUrl:
          'https://sso.staging.example.com/oauth/authorize?client_id=YOUR_CLIENT_ID&redirect_uri=yourapp://auth&scope=openid&response_type=code',
      logoutUrl:
          'https://sso.staging.example.com/logout?post_logout_redirect_uri=yourapp://logout',
      ssoRegister:
          'https://sso.staging.example.com/oauth/authorize?client_id=YOUR_CLIENT_ID&redirect_uri=yourapp://auth&scope=openid&response_type=code&prompt=register',
      editProfileUrl:
          'https://sso.staging.example.com/edit-profile?redirect_uri=yourapp://profile',
      profilePictureBaseUrl: 'https://sso.staging.example.com/assets/profile/',
    ),
    Flavor.prod: const FlavorValues(
      baseUrl: 'https://api.example.com/',
      webSocketUrl: 'wss://api.example.com/ws',
      ssoUrl:
          'https://sso.example.com/oauth/authorize?client_id=YOUR_CLIENT_ID&redirect_uri=yourapp://auth&scope=openid&response_type=code',
      logoutUrl:
          'https://sso.example.com/logout?post_logout_redirect_uri=yourapp://logout',
      ssoRegister:
          'https://sso.example.com/oauth/authorize?client_id=YOUR_CLIENT_ID&redirect_uri=yourapp://auth&scope=openid&response_type=code&prompt=register',
      editProfileUrl:
          'https://sso.example.com/edit-profile?redirect_uri=yourapp://profile',
      profilePictureBaseUrl: 'https://sso.example.com/assets/profile/',
    ),
  };
}

/// Flavor-specific values
class FlavorValues {
  const FlavorValues({
    required this.baseUrl,
    required this.webSocketUrl,
    required this.ssoUrl,
    required this.logoutUrl,
    required this.ssoRegister,
    required this.editProfileUrl,
    required this.profilePictureBaseUrl,
  });

  /// Factory for unknown/default flavor
  factory FlavorValues.unknown() => const FlavorValues(
        baseUrl: '',
        webSocketUrl: '',
        ssoUrl: '',
        logoutUrl: '',
        ssoRegister: '',
        editProfileUrl: '',
        profilePictureBaseUrl: '',
      );

  /// API base URL
  final String baseUrl;

  /// WebSocket URL
  final String webSocketUrl;

  /// SSO authorization URL (login)
  final String ssoUrl;

  /// SSO logout URL
  final String logoutUrl;

  /// SSO registration URL
  final String ssoRegister;

  /// SSO edit profile URL
  final String editProfileUrl;

  /// Base URL for profile pictures
  final String profilePictureBaseUrl;
}
