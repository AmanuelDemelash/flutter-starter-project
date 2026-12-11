/// App Router
///
/// Centralized routing configuration using GoRouter.
/// Defines all app routes, guards, and navigation utilities.
///
/// ## Usage:
/// ```dart
/// // In main.dart
/// MaterialApp.router(
///   routerConfig: AppRouter.router,
/// )
///
/// // Navigate
/// context.go('/home');
/// context.push('/profile');
/// context.pop();
///
/// // Navigate with parameters
/// context.go('/user/123');
/// context.push('/product', extra: product);
/// ```
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:twof_starter_flutter/core/di/injection.dart';
import 'package:twof_starter_flutter/core/storage/secure_storage_service.dart';
import 'package:twof_starter_flutter/features/auth/presentation/pages/login_page.dart';
import 'package:twof_starter_flutter/features/auth/presentation/pages/splash_page.dart';
import 'package:twof_starter_flutter/features/home/presentation/pages/home_page.dart';

/// App router configuration.
class AppRouter {
  AppRouter._();

  // ─────────────────────────────────────────────────────────────────────────
  // Route Paths
  // ─────────────────────────────────────────────────────────────────────────

  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String settings = '/settings';

  // ─────────────────────────────────────────────────────────────────────────
  // Router Configuration
  // ─────────────────────────────────────────────────────────────────────────

  /// Global navigator key
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  /// GoRouter instance
  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: splash,
    debugLogDiagnostics: true,
    redirect: _guard,
    routes: _routes,
    errorBuilder: (context, state) => _ErrorPage(error: state.error),
  );

  /// App routes
  static final List<RouteBase> _routes = [
    // Splash / Loading
    GoRoute(
      path: splash,
      name: 'splash',
      builder: (context, state) => const SplashPage(),
    ),

    // Auth routes
    GoRoute(
      path: login,
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),

    // Home routes
    GoRoute(
      path: home,
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),

    // Profile
    // GoRoute(
    //   path: profile,
    //   name: 'profile',
    //   builder: (context, state) => const ProfilePage(),
    // ),

    // Settings
    // GoRoute(
    //   path: settings,
    //   name: 'settings',
    //   builder: (context, state) => const SettingsPage(),
    // ),
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // Route Guard
  // ─────────────────────────────────────────────────────────────────────────

  /// Route guard for authentication
  static Future<String?> _guard(
    BuildContext context,
    GoRouterState state,
  ) async {
    final isLoggedIn = await getIt<SecureStorageService>().hasAccessToken();
    final isSplash = state.matchedLocation == splash;
    final isLoginRoute = state.matchedLocation == login;

    // Allow splash to load
    if (isSplash) return null;

    // Not logged in and not on login page -> redirect to login
    if (!isLoggedIn && !isLoginRoute) {
      return login;
    }

    // Logged in and on login page -> redirect to home
    if (isLoggedIn && isLoginRoute) {
      return home;
    }

    // No redirect needed
    return null;
  }
}

/// Error page for unknown routes
class _ErrorPage extends StatelessWidget {
  const _ErrorPage({this.error});

  final Exception? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              error?.toString() ?? 'Unknown error',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(AppRouter.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    );
  }
}
