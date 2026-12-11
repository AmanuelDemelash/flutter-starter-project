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

import 'package:get_it/get_it.dart';

import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:twof_starter_flutter/core/network/dio_client.dart';
import 'package:twof_starter_flutter/core/network/network_info.dart';
import 'package:twof_starter_flutter/core/network/web_socket_service.dart';
import 'package:twof_starter_flutter/core/permissions/permission_service.dart';
import 'package:twof_starter_flutter/core/platform/device_info_service.dart';
import 'package:twof_starter_flutter/core/storage/hive_service.dart';
import 'package:twof_starter_flutter/core/storage/prefs_service.dart';
import 'package:twof_starter_flutter/core/storage/secure_storage_service.dart';
import 'package:twof_starter_flutter/features/sample/sample_repository.dart';
import 'package:twof_starter_flutter/services/analytics/analytics_service.dart';
import 'package:twof_starter_flutter/services/background/background_task_service.dart';
import 'package:twof_starter_flutter/services/background/foreground_notification_service.dart';
import 'package:twof_starter_flutter/services/crash/crash_service.dart';
import 'package:twof_starter_flutter/services/force_update/force_update_service.dart';
import 'package:twof_starter_flutter/services/push/push_notification_service.dart';
import 'package:twof_starter_flutter/services/sso/sso_service.dart';

/// Global GetIt instance
final GetIt getIt = GetIt.instance;

/// Configure all dependencies.
/// Call this once at app startup, before runApp.
Future<void> configureDependencies() async {
  // ─────────────────────────────────────────────────────────────────────────
  // Core Services (always registered)
  // ─────────────────────────────────────────────────────────────────────────

  // Logger
  getIt.registerLazySingleton<AppLogger>(AppLogger.new);

  // Storage
  getIt.registerLazySingleton<SecureStorageService>(
    SecureStorageService.new,
  );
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

  getIt.registerLazySingleton<SampleRepository>(
    () => SampleRepository(
      dioClient: getIt<DioClient>(),
      hiveService: getIt<HiveService>(),
    ),
  );

  // ─────────────────────────────────────────────────────────────────────────
  // Optional Services (can be removed if not needed)
  // ─────────────────────────────────────────────────────────────────────────

  // WebSocket - Remove if not using real-time features
  getIt.registerLazySingleton<WebSocketService>(WebSocketService.new);

  // Firebase Services - Remove if not using Firebase
  _registerFirebaseServices();

  // Background Services - Remove if not using background tasks
  _registerBackgroundServices();

  // SSO Service - Remove if not using company SSO
  _registerSsoService();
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
  getIt.registerLazySingleton<BackgroundTaskService>(
    BackgroundTaskService.new,
  );
  getIt.registerLazySingleton<ForegroundNotificationService>(
    ForegroundNotificationService.new,
  );
}

/// Register SSO service.
/// To remove: Delete this method call and related imports.
void _registerSsoService() {
  getIt.registerLazySingleton<SsoService>(
    () => SsoServiceImpl(getIt<SecureStorageService>()),
  );
}

/// Reset all registered services (useful for testing).
Future<void> resetDependencies() async {
  await getIt.reset();
}

/// Check if a service is registered.
bool isRegistered<T extends Object>() => getIt.isRegistered<T>();
