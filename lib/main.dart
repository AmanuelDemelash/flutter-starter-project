/// 2F Capital Flutter Starter
///
/// Production-ready Flutter starter project with modular architecture.
///
/// ## Bootstrap Flow:
/// 1. Initialize Flutter bindings
/// 2. Set app flavor
/// 3. Load environment configuration
/// 4. Initialize Firebase
/// 5. Initialize Hive (local cache)
/// 6. Configure dependency injection
/// 7. Initialize device info
/// 8. Setup lifecycle observer
/// 9. Initialize optional services (push, background tasks)
/// 10. Run app
library;

// TODO: Remove ignore when Firebase is configured
// ignore_for_file: unused_import

import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:twof_starter_flutter/app/app.dart';
import 'package:twof_starter_flutter/core/config/environment.dart';
import 'package:twof_starter_flutter/core/config/flavor_config.dart';
import 'package:twof_starter_flutter/core/di/injection.dart';
import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:twof_starter_flutter/core/platform/device_info_service.dart';
import 'package:twof_starter_flutter/core/storage/hive_service.dart';
import 'package:twof_starter_flutter/core/utils/app_lifecycle_observer.dart';
import 'package:twof_starter_flutter/services/background/background_task_service.dart';
import 'package:twof_starter_flutter/services/crash/crash_service.dart';
import 'package:twof_starter_flutter/services/push/push_notification_service.dart';

/// Main entry point
void main() async {
  await bootstrap();
}

/// Bootstrap the application.
/// Initializes all services and runs the app.
Future<void> bootstrap() async {
  // Catch all errors in zone
  await runZonedGuarded(
    () async {
      // Initialize Flutter bindings
      WidgetsFlutterBinding.ensureInitialized();

      // Set preferred orientations
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      // Set flavor (change this for different builds)
      FlavorConfig.appFlavor = Flavor.dev;

      // Load environment configuration
      await Environment.load();

      // Initialize Firebase
      // Note: Run `flutterfire configure` to generate firebase_options.dart
      // await Firebase.initializeApp(
      //   options: DefaultFirebaseOptions.currentPlatform,
      // );

      // Initialize Hive for local storage
      await Hive.initFlutter();

      // Configure dependency injection
      await configureDependencies();

      // Initialize device info
      await getIt<DeviceInfoService>().init();

      // Initialize Hive service (opens default box)
      await getIt<HiveService>().init();

      // Setup app lifecycle observer
      final logger = getIt<AppLogger>();
      AppLifecycleObserver(
        onResumed: () => logger.info('App resumed'),
        onPaused: () => logger.info('App paused'),
      ).attach();

      // Initialize crash service (sets up Flutter error handling)
      // await getIt<CrashService>().initialize();

      // Initialize push notifications (if enabled)
      if (Environment.featureFlagPush) {
        // await getIt<PushNotificationService>().initialize();
      }

      // Initialize background tasks (if enabled)
      if (Environment.featureFlagBackgroundTasks) {
        // await getIt<BackgroundTaskService>().initialize();
      }

      // Log app started
      logger.info(
        'App started - Flavor: ${FlavorConfig.flavorName}, Version: ${getIt<DeviceInfoService>().fullVersion}',
      );

      // Run the app
      runApp(const App());
    },
    (error, stack) {
      // Handle uncaught errors
      if (kDebugMode) {
        print('Uncaught error: $error');
        print(stack);
      }

      // Report to Crashlytics
      // getIt<CrashService>().recordFatalError(error, stack);
    },
  );
}
