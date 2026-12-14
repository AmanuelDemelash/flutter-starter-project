/// Dependency Injection
///
/// Centralized service registration using get_it.
/// All services are registered here and can be accessed via `getIt<ServiceType>()`.
///
/// ## Usage:
/// ```dart
/// // Initialize at app startup
/// await configureDependencies();
///
/// // Access services anywhere
/// final logger = getIt<AppLogger>();
/// final dioClient = getIt<DioClient>();
/// final secureStorage = getIt<SecureStorageService>();
///
/// // In widgets/blocs
/// class MyBloc extends Bloc<MyEvent, MyState> {
///   MyBloc() : _api = getIt<DioClient>();
///   final DioClient _api;
/// }
/// ```
///
/// ## To Remove a Feature:
/// 1. Delete the feature's service files
/// 2. Remove the registration from this file
/// 3. Remove from pubspec.yaml
/// 4. Remove initialization from main.dart (if any)
library;

import 'package:flutter_starter_app/core/common/bloc/internet_connection_bloc/connectivity_bloc.dart';
import 'package:flutter_starter_app/core/common/bloc/language_bloc/language_bloc.dart';
import 'package:flutter_starter_app/core/common/bloc/theme_bloc/theme_bloc.dart';
import 'package:flutter_starter_app/core/logging/app_logger.dart';
import 'package:flutter_starter_app/core/network/dio_client.dart';
import 'package:flutter_starter_app/core/network/network_info.dart';
import 'package:flutter_starter_app/core/network/web_socket_service.dart';
import 'package:flutter_starter_app/core/permissions/permission_service.dart';
import 'package:flutter_starter_app/core/platform/device_info_service.dart';
import 'package:flutter_starter_app/core/storage/hive_service.dart';
import 'package:flutter_starter_app/core/storage/prefs_service.dart';
import 'package:flutter_starter_app/core/storage/secure_storage_service.dart';
import 'package:flutter_starter_app/services/analytics/analytics_service.dart';
import 'package:flutter_starter_app/services/background/background_task_service.dart';
import 'package:flutter_starter_app/services/background/foreground_notification_service.dart';
import 'package:flutter_starter_app/services/crash/crash_service.dart';
import 'package:flutter_starter_app/services/force_update/force_update_service.dart';
import 'package:flutter_starter_app/services/push/push_notification_service.dart';
import 'package:get_it/get_it.dart';

/// Global GetIt instance
final GetIt getIt = GetIt.instance;

/// Configure all dependencies.
/// Call this once at app startup, before runApp.
Future<void> configureDependencies() async {
  // ─────────────────────────────────────────────────────────────────────────
  // Core Services (always registered)
  // ─────────────────────────────────────────────────────────────────────────
  // CONNECTIVIY BLOC
  getIt.registerLazySingleton<ConnectivityBloc>(ConnectivityBloc.new);
  // LANGUAGE BLOC
  getIt.registerLazySingleton<LanguageBloc>(LanguageBloc.new);
  // THEME BLOC
  getIt.registerLazySingleton<ThemeBloc>(ThemeBloc.new);
  // Logger
  getIt.registerLazySingleton<AppLogger>(AppLogger.new);

  // Storage
  getIt.registerLazySingleton<SecureStorageService>(SecureStorageService.new);
  getIt.registerLazySingleton<HiveService>(HiveService.new);
  getIt.registerLazySingleton<PrefsService>(PrefsService.new);

  // Network
  getIt.registerLazySingleton<NetworkInfo>(NetworkInfoImpl.new);
  getIt.registerLazySingleton<DioClient>(
    () => DioClient(getIt<SecureStorageService>()),
  );

  // Platform
  getIt.registerLazySingleton<PermissionService>(PermissionService.new);
  getIt.registerLazySingleton<DeviceInfoService>(DeviceInfoService.new);

  // Force Update
  getIt.registerLazySingleton<ForceUpdateService>(
    () => ForceUpdateService(deviceInfoService: getIt<DeviceInfoService>()),
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Sample Feature (remove when adding your own features)
  // ─────────────────────────────────────────────────────────────────────────

  // ─────────────────────────────────────────────────────────────────────────
  // Optional Services (can be removed if not needed)
  // ─────────────────────────────────────────────────────────────────────────

  // WebSocket - Remove if not using real-time features
  getIt.registerLazySingleton<WebSocketService>(WebSocketService.new);

  // Firebase Services - Remove if not using Firebase
  _registerFirebaseServices();

  // Background Services - Remove if not using background tasks
  _registerBackgroundServices();
}

/// Register Firebase-related services.
/// To remove: Delete this method call and related imports.
void _registerFirebaseServices() {
  getIt.registerLazySingleton<AnalyticsService>(AnalyticsService.new);
  getIt.registerLazySingleton<CrashService>(CrashService.new);
  getIt.registerLazySingleton<PushNotificationService>(
    PushNotificationService.new,
  );
}

/// Register background task services.
/// To remove: Delete this method call and related imports.
void _registerBackgroundServices() {
  getIt.registerLazySingleton<BackgroundTaskService>(BackgroundTaskService.new);
  getIt.registerLazySingleton<ForegroundNotificationService>(
    ForegroundNotificationService.new,
  );
}

/// Reset all registered services (useful for testing).
Future<void> resetDependencies() async {
  await getIt.reset();
}

/// Check if a service is registered.
bool isRegistered<T extends Object>() => getIt.isRegistered<T>();
