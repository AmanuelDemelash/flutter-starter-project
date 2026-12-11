/// Splash Page
///
/// Initial loading screen shown at app startup.
/// Handles initialization and navigation to login or home.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:twof_starter_flutter/app/router.dart';
import 'package:twof_starter_flutter/core/config/flavor_config.dart';
import 'package:twof_starter_flutter/core/constants/app_constants.dart';
import 'package:twof_starter_flutter/core/di/injection.dart';
import 'package:twof_starter_flutter/core/storage/secure_storage_service.dart';

/// Splash screen widget.
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    // Simulate splash duration for branding
    await Future<void>.delayed(AppConstants.splashDuration);

    if (!mounted) return;

    // Check if user is logged in
    final hasToken = await getIt<SecureStorageService>().hasAccessToken();

    if (!mounted) return;

    // Navigate based on auth state
    if (hasToken) {
      context.go(AppRouter.home);
    } else {
      context.go(AppRouter.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                Icons.rocket_launch,
                size: 64,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 24),

            // App name
            Text(
              FlavorConfig.appTitle,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 48),

            // Loading indicator
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
