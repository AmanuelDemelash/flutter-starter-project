/// Flavor Configuration
///
/// Manages app flavors (dev, staging, prod) with environment-specific values.
/// Includes API base URLs, WebSocket URLs, and other flavor-dependent configuration.
///
/// ## Usage:
/// ```dart
/// // Set flavor at app startup
/// FlavorConfig.appFlavor = Flavor.dev;
///
/// // Access values
/// final baseUrl = FlavorConfig.values.baseUrl;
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
        return 'Flutter Starter App (Dev)';
      case Flavor.staging:
        return 'Flutter Starter App (Staging)';
      case Flavor.prod:
        return 'Flutter Starter App';
      case null:
        return 'Flutter Starter App';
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
    ),
    Flavor.staging: const FlavorValues(
      baseUrl: 'https://api.staging.example.com/',
      webSocketUrl: 'wss://api.staging.example.com/ws',
    ),
    Flavor.prod: const FlavorValues(
      baseUrl: 'https://api.example.com/',
      webSocketUrl: 'wss://api.example.com/ws',
    ),
  };
}

/// Flavor-specific values
class FlavorValues {
  const FlavorValues({
    required this.baseUrl,
    required this.webSocketUrl,
  });

  /// Factory for unknown/default flavor
  factory FlavorValues.unknown() => const FlavorValues(
        baseUrl: '',
        webSocketUrl: '',
      );

  /// API base URL
  final String baseUrl;

  /// WebSocket URL
  final String webSocketUrl;
}
