/// SSO Service
///
/// Handles Single Sign-On authentication using company SSO.
/// Opens SSO login page in WebView and handles callback with token.
///
/// ## Usage:
/// ```dart
/// final ssoService = getIt<SsoService>();
///
/// // Sign in with SSO
/// final token = await ssoService.signIn();
/// if (token != null) {
///   // Token received, save and proceed
///   await secureStorage.saveAccessToken(token);
///   navigateToHome();
/// }
///
/// // Sign out
/// await ssoService.signOut();
///
/// // Open registration
/// final registered = await ssoService.register();
///
/// // Edit profile in SSO
/// await ssoService.editProfile();
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file and services/sso folder
/// 2. Remove `flutter_inappwebview` and `app_links` from pubspec.yaml
/// 3. Remove SsoService registration from injection.dart
library;

import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'package:twof_starter_flutter/core/config/flavor_config.dart';
import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:twof_starter_flutter/core/storage/secure_storage_service.dart';

/// Abstract SSO service interface.
abstract class SsoService {
  /// Sign in via SSO and return access token.
  Future<String?> signIn();

  /// Register via SSO and return access token.
  Future<String?> register();

  /// Sign out from SSO.
  Future<void> signOut();

  /// Edit profile in SSO.
  Future<void> editProfile();
}

/// SSO service implementation using WebView and deep links.
class SsoServiceImpl implements SsoService {
  SsoServiceImpl(
    this._secureStorage, {
    AppLogger? logger,
  }) : _logger = logger ?? AppLogger();

  final SecureStorageService _secureStorage;
  final AppLogger _logger;
  final AppLinks _appLinks = AppLinks();

  StreamSubscription<Uri>? _linkSubscription;

  // ─────────────────────────────────────────────────────────────────────────
  // Sign In
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Future<String?> signIn() async {
    final ssoUrl = FlavorConfig.values.ssoUrl;
    if (ssoUrl.isEmpty) {
      _logger.error('SSO URL not configured');
      return null;
    }

    return _openSsoWebView(ssoUrl);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Register
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Future<String?> register() async {
    final registerUrl = FlavorConfig.values.ssoRegister;
    if (registerUrl.isEmpty) {
      _logger.error('SSO register URL not configured');
      return null;
    }

    return _openSsoWebView(registerUrl);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Sign Out
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Future<void> signOut() async {
    // Clear local tokens
    await _secureStorage.clearTokens();

    // Open logout URL if configured
    final logoutUrl = FlavorConfig.values.logoutUrl;
    if (logoutUrl.isNotEmpty) {
      // Could open in WebView or just call the URL
      _logger.info('Signed out from SSO');
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Edit Profile
  // ─────────────────────────────────────────────────────────────────────────

  @override
  Future<void> editProfile() async {
    final editUrl = FlavorConfig.values.editProfileUrl;
    if (editUrl.isEmpty) {
      _logger.error('Edit profile URL not configured');
      return;
    }

    await _openSsoWebView(editUrl);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // WebView Handling
  // ─────────────────────────────────────────────────────────────────────────

  Future<String?> _openSsoWebView(String url) async {
    final completer = Completer<String?>();

    // Listen for deep link callback
    _linkSubscription = _appLinks.uriLinkStream.listen((uri) {
      _logger.debug('SSO callback received: $uri');

      // Extract token from callback URL
      final token = _extractTokenFromUri(uri);
      if (token != null && !completer.isCompleted) {
        completer.complete(token);
      }
    });

    // Create in-app browser
    final browser = SsoInAppBrowser(
      onClosed: () {
        if (!completer.isCompleted) {
          completer.complete(null);
        }
        _linkSubscription?.cancel();
      },
      onUrlLoaded: (url) {
        // Check if redirected to callback URL
        if (url.contains('yourapp://') || url.contains('token=')) {
          final uri = Uri.tryParse(url);
          if (uri != null) {
            final token = _extractTokenFromUri(uri);
            if (token != null && !completer.isCompleted) {
              completer.complete(token);
            }
          }
        }
      },
    );

    // Open SSO URL
    await browser.openUrlRequest(
      urlRequest: URLRequest(url: WebUri(url)),
      settings: InAppBrowserClassSettings(
        browserSettings: InAppBrowserSettings(
          hideUrlBar: true,
        ),
        webViewSettings: InAppWebViewSettings(
          useShouldOverrideUrlLoading: true,
        ),
      ),
    );

    return completer.future;
  }

  String? _extractTokenFromUri(Uri uri) {
    // Try different parameter names
    return uri.queryParameters['token'] ??
        uri.queryParameters['access_token'] ??
        uri.queryParameters['code'];
  }
}

/// Custom InAppBrowser for SSO flow.
class SsoInAppBrowser extends InAppBrowser {
  SsoInAppBrowser({
    required this.onClosed,
    required this.onUrlLoaded,
  });

  final VoidCallback onClosed;
  final void Function(String url) onUrlLoaded;

  @override
  Future<void> onBrowserCreated() async {
    // Browser created
  }

  @override
  Future<void> onLoadStart(WebUri? url) async {
    if (url != null) {
      onUrlLoaded(url.toString());
    }
  }

  @override
  Future<void> onLoadStop(WebUri? url) async {
    if (url != null) {
      onUrlLoaded(url.toString());
    }
  }

  @override
  void onExit() {
    onClosed();
  }
}

/// Alias for Color since we can't import flutter material in this file
class Color {
  const Color.fromARGB(int a, int r, int g, int b);
}

typedef VoidCallback = void Function();
