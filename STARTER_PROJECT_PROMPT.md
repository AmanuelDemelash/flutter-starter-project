# 2F Capital Flutter Starter Project — Cursor Prompt

This document is a **copy-paste prompt for Cursor** to generate a **production-ready, modular Flutter starter project** for 2F Capital. Every developer can use this starter; any feature (analytics, background tasks, SSO, push, etc.) can be removed without breaking the rest.

---

## How to use

1. Open Cursor and create or open a Flutter project.
2. Paste the **entire "Copy-paste prompt for Cursor"** section below into the AI command.
3. The AI will generate the full folder structure, configs, and sample code.
4. Run `flutter pub get`, then optionally remove any modules you don’t need.

---

## Copy-paste prompt for Cursor

```markdown
You are an expert Flutter engineer. Create a **production-ready Flutter starter project** for 2F Capital. This starter will be used by every developer. The project must be **modular**: any feature can be removed without breaking the rest of the codebase.

---

## Goals

- **Clean Architecture** with feature-based structure (data / domain / presentation).
- **BLoC** for state management (optional Hydrated BLoC for persistence).
- **get_it** for DI (optional **injectable** codegen).
- **Dio** for networking (optional **Retrofit** codegen).
- **Firebase**: Analytics, Crashlytics, Messaging (push).
- **GoRouter** for navigation.
- **Background tasks**: WorkManager + flutter_background_service + isolates for heavy work off main thread.
- **Storage**: flutter_secure_storage (tokens), Hive (cache), shared_preferences (simple prefs).
- **Permissions**: Modern handling (notification, location, camera, etc.) with permission_handler; open app settings when permanently denied.
- **SSO**: Placeholder for company SSO (OAuth URLs + WebView / app_links for callback); flavor-based SSO URLs.
- **WebSocket** support for live updates.
- **Env + flavors**: JSON env files (dev/staging/prod) + dotenv; flavor config for base URL and SSO URLs.
- **Strong linting**: analysis_options.yaml with strict, clean rules; no merge without clean analyze.
- **GitHub Actions CI**: format check, analyze, test (and optionally build) on PR and push to main.
- **Every utility and service** must have a **usage example in a comment block at the top** of the file.

---

## Modularity (removing features)

- Each of the following can be removed independently: Firebase (analytics/crashlytics/messaging), background tasks, SSO, WebSocket, Hive, injectable, Retrofit. Document in README: "To remove X, delete folder Y and remove from injection.dart and pubspec.yaml."
- Core app should bootstrap only what is registered in DI; if a service is not registered, it must not be required at startup.

---

## 1) Project structure (create exactly)

```
lib/
  app/
    app.dart
    router.dart
    theme/
      app_theme.dart
  core/
    config/
      environment.dart
      api_endpoints.dart
      flavor_config.dart          # Flavor enum + FlavorValues (baseUrl, ssoUrl, logoutUrl, ssoRegister, etc.)
    constants/
      app_constants.dart
      env_keys.dart
    di/
      injection.dart
      injection_container.config.dart   # if injectable used
    error/
      failure.dart
      result.dart
    logging/
      app_logger.dart
    network/
      network_info.dart
      dio_client.dart
      web_socket_service.dart
      interceptors/
        auth_interceptor.dart
        error_interceptor.dart
        logging_interceptor.dart
    permissions/
      permission_service.dart
    platform/
      device_info_service.dart
    storage/
      secure_storage_service.dart
      hive_service.dart
      prefs_service.dart
    utils/
      debounce.dart
      time_utils.dart
      isolate_utils.dart         # spawn heavy work in isolate, return result
  features/
    auth/
      data/
      domain/
      presentation/
    home/
      data/
      domain/
      presentation/
  services/
    analytics/
      analytics_service.dart
    crash/
      crash_service.dart
    push/
      push_notification_service.dart
    sso/
      sso_service.dart           # abstract + impl (WebView + app_links / deep link)
    background/
      background_task_service.dart
      foreground_notification_service.dart
  shared/
    widgets/
    extensions/
  env/
    dev.json
    staging.json
    prod.json
test/
  features/
  core/
integration_test/
.github/
  workflows/
    flutter_ci.yml
```

---

## 2) pubspec.yaml

Include these packages. Use compatible versions (SDK >=3.3.0 <4.0.0). Run `flutter pub get` after adding.

```yaml
name: twof_starter_flutter
description: 2F Capital Flutter starter project
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.3.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

  # State management
  flutter_bloc: ^8.1.6
  hydrated_bloc: ^9.1.5
  bloc_concurrency: ^0.2.5
  equatable: ^2.0.5

  # DI
  get_it: ^7.7.0
  injectable: ^2.4.4

  # Networking
  dio: ^5.7.0
  retrofit: ^4.1.0
  connectivity_plus: ^6.1.0
  pretty_dio_logger: ^1.4.0
  web_socket_channel: ^3.0.1

  # Routing
  go_router: ^14.2.0

  # Storage
  flutter_secure_storage: ^9.2.4
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.5.3

  # Firebase
  firebase_core: ^3.12.0
  firebase_analytics: ^11.4.3
  firebase_crashlytics: ^4.3.3
  firebase_messaging: ^15.0.4
  flutter_local_notifications: ^18.0.1

  # Background tasks
  workmanager: ^0.5.2
  flutter_background_service: ^5.1.0

  # Permissions & device
  permission_handler: ^11.3.1
  device_info_plus: ^10.1.2
  package_info_plus: ^8.0.2
  app_settings: ^5.1.1

  # Logging & utils
  logger: ^2.4.0
  collection: ^1.18.0
  uuid: ^4.5.1
  intl: ^0.20.2
  jwt_decoder: ^2.0.1
  dartz: ^0.10.1
  flutter_dotenv: ^5.2.1
  app_links: ^6.3.2
  path_provider: ^2.1.4
  path: ^1.9.0
  webview_flutter: ^4.13.0
  flutter_inappwebview: ^6.1.5

dev_dependencies:
  flutter_test:
    sdk: flutter
  integration_test:
    sdk: flutter
  bloc_test: ^9.1.7
  mocktail: ^1.0.4
  build_runner: ^2.4.12
  injectable_generator: ^2.6.2
  retrofit_generator: ^8.0.6
  freezed: ^2.5.7
  freezed_annotation: ^2.4.4
  json_serializable: ^6.8.0
  json_annotation: ^4.9.0
  flutter_lints: ^4.0.0

flutter:
  uses-material-design: true
  assets:
    - env/
```

---

## 3) analysis_options.yaml

Strict and clean. Exclude generated files. Enforce style and safety so PRs stay consistent and analyzers pass before merge.

```yaml
include: package:flutter_lints/flutter.yaml

analyzer:
  exclude:
    - '**/*.g.dart'
    - '**/*.freezed.dart'
    - '**/*.config.dart'
  language:
    strict-casts: true
    strict-inference: true

linter:
  rules:
    avoid_print: true
    avoid_dynamic_calls: true
    cancel_subscriptions: true
    close_sinks: true
    prefer_const_constructors: true
    prefer_const_declarations: true
    prefer_final_locals: true
    prefer_final_in_for_each: true
    always_use_package_imports: true
    prefer_single_quotes: true
    require_trailing_commas: true
    sort_child_properties_last: true
    directives_ordering: true
    unawaited_futures: true
    use_key_in_widget_constructors: true
    use_super_parameters: true
    unnecessary_await_in_return: true
    avoid_redundant_argument_values: true
```

---

## 4) GitHub Actions CI — .github/workflows/flutter_ci.yml

Runs on PR and push to main. Format check, analyze, test. Use Flutter stable (e.g. 3.22.x).

```yaml
name: Flutter CI

on:
  pull_request:
  push:
    branches: [main]

jobs:
  analyze-and-test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.22.2'
          channel: 'stable'
          cache: true

      - name: Install dependencies
        run: flutter pub get

      - name: Format check
        run: dart format --output=none --set-exit-if-changed .

      - name: Analyze
        run: flutter analyze

      - name: Run tests
        run: flutter test --test-randomize-ordering-seed random
```

---

## 5) Core utilities and services (with usage examples)

For **every** file below, add a top-of-file comment block with a **usage example**, then the implementation.

### 5.1 App logger (core/logging/app_logger.dart)

```dart
/// Usage:
///   final log = AppLogger();
///   log.info('App started');
///   log.error('Failed', error, stackTrace);
```

### 5.2 Environment (core/config/environment.dart)

Load from env JSON + dotenv. Expose baseUrl, enableLogging, timeoutMs. Usage: `await Environment.load(); final url = Environment.baseUrl;`

### 5.3 API endpoints (core/config/api_endpoints.dart)

Constants: login, refreshToken, ssoToken, ssoAuthorize. Usage: `ApiEndpoints.login`.

### 5.4 Flavor config (core/config/flavor_config.dart)

Enum Flavor { dev, staging, prod }. FlavorValues: baseUrl, ssoUrl, logoutUrl, ssoRegister, editProfileUrl, profilePictureBaseUrl (and any other app-specific URLs). FlavorConfig.values returns current flavor values. Usage: `FlavorConfig.values.baseUrl`, `FlavorConfig.values.ssoUrl`.

### 5.5 Dio client (core/network/dio_client.dart)

Build Dio with baseUrl from Environment/FlavorConfig, timeouts, interceptors: AuthInterceptor(secureStorage, dio), ErrorInterceptor(), LoggingInterceptor (if enableLogging). Usage: `dioClient.get('/profile')`, `dioClient.post('/auth/login', data: body)`.

### 5.6 Auth interceptor (core/network/interceptors/auth_interceptor.dart)

OnRequest: read access token from SecureStorageService, add Authorization header; skip for login/refresh/sso paths. OnError 401: refresh token via refresh endpoint, retry request. Usage: added to Dio in DioClient.

### 5.7 Error interceptor (core/network/interceptors/error_interceptor.dart)

Map timeout/connection errors to clear exceptions. Usage: added to Dio in DioClient.

### 5.8 Logging interceptor (core/network/interceptors/logging_interceptor.dart)

Log request/response in debug; do not log sensitive headers. Usage: added to Dio when Environment.enableLogging.

### 5.9 Secure storage (core/storage/secure_storage_service.dart)

FlutterSecureStorage: saveAccessToken, readAccessToken, saveRefreshToken, readRefreshToken, clear. Usage: `await secureStorage.saveAccessToken(token); final t = await secureStorage.readAccessToken();`

### 5.10 Hive service (core/storage/hive_service.dart)

init(), put(key, value), get<T>(key), clear(). Usage: `await hiveService.init(); hiveService.put('profile', data); hiveService.get<Map>('profile');`

### 5.11 Prefs service (core/storage/prefs_service.dart)

getString/setString, getBool/setBool, getInt/setInt (via SharedPreferences). Usage: `await prefsService.setString('locale', 'en'); prefsService.getString('locale');`

### 5.12 Network info (core/network/network_info.dart)

Abstract class NetworkInfo with isConnected. Impl uses connectivity_plus. Usage: `final ok = await networkInfo.isConnected;`

### 5.13 Permission service (core/permissions/permission_service.dart)

Request notification, location, camera (separate methods); check status (granted/denied/permanentlyDenied); open app settings via permission_handler's `openAppSettings()` (not recursive). Usage: `final ok = await permissionService.requestNotification(); if (!ok) await permissionService.openAppSettings();`

### 5.14 Device info service (core/platform/device_info_service.dart)

Wrap device_info_plus and package_info_plus; expose deviceId, appVersion, buildNumber. Usage: `await deviceInfoService.init(); deviceInfoService.appVersion`.

### 5.15 Analytics service (services/analytics/analytics_service.dart)

FirebaseAnalytics; logEvent(name, params). Usage: `analyticsService.logEvent('login_success', {'method': 'password'});`

### 5.16 Crash service (services/crash/crash_service.dart)

FirebaseCrashlytics; recordError(error, stack, reason). Usage: `crashService.logError('reason', error, stackTrace);`

### 5.17 Push notification service (services/push/push_notification_service.dart)

Firebase Messaging + flutter_local_notifications; request permission, init local notifications, handle onMessage (foreground), onMessageOpenedApp, background handler. Usage: `await pushNotificationService.initialize();`

### 5.18 Background task service (services/background/background_task_service.dart)

Workmanager: initialize with top-level callback dispatcher, register periodic/one-off tasks. In dispatcher, heavy work should run in isolate or native code. Usage: `await backgroundTaskService.initialize(); await backgroundTaskService.registerSyncTask();`

### 5.19 Foreground notification service (services/background/foreground_notification_service.dart)

flutter_background_service for long-running foreground tasks (e.g. location, music). Usage: `await foregroundNotificationService.start();`

### 5.20 Isolate utils (core/utils/isolate_utils.dart)

Helper to run heavy computation in isolate and return result (e.g. JSON decode, image process). Usage: `final result = await IsolateUtils.runInIsolate(() => heavyComputation());`

### 5.21 WebSocket service (core/network/web_socket_service.dart)

Connect with optional auth header, send, listen, disconnect. Usage: `webSocketService.connect(token); webSocketService.send(jsonEncode(data));`

### 5.22 SSO service (services/sso/sso_service.dart)

Abstract: signIn() -> Future<String? token>, signOut(). Impl: open SSO authorize URL in WebView (flutter_inappwebview), listen for redirect/deep link (app_links), parse token from query. Use FlavorConfig.values.ssoUrl, ssoRegister, logoutUrl. Usage: `final token = await ssoService.signIn(); if (token != null) await secureStorage.saveAccessToken(token);`

### 5.23 Debounce (core/utils/debounce.dart)

Debouncer with duration; call debounce(() => fn()). Usage: `debouncer.debounce(() => search(query));`

### 5.24 Time utils (core/utils/time_utils.dart)

Format date/time, parse, relative time (e.g. timeago). Usage: `TimeUtils.formatDate(DateTime.now());`

---

## 6) App entrypoint (main.dart)

Bootstrap: WidgetsFlutterBinding.ensureInitialized, Environment.load, Firebase.initializeApp, Hive.initFlutter, configureDependencies (get_it), then optional: PushNotificationService.initialize(), BackgroundTaskService.initialize(). Wrap runApp in runZonedGuarded and report uncaught errors to CrashService. Usage: `void main() async => await bootstrap();`

---

## 7) Dependency injection (core/di/injection.dart)

Register all core services (logger, env, secure storage, prefs, hive, network info, dio client, permission service, device info, analytics, crash, push, background, sso, web socket). Use factories/singletons so that removing a feature = removing its registration and not calling it at bootstrap.

---

## 8) Requirements summary

- All services injectable and testable; no UI in services/repositories.
- Provide one example unit test for a BLoC and one for a repository.
- Feature flags can be read from env JSON.
- Each module independent so features can be removed safely; document removal in README.
- Every utility and service file has a usage example comment block at the top.
```

---

## Notes

- This prompt aligns with 2F Capital’s production apps (e.g. ride-plus, fetroader): flavors, SSO URLs, WebView SSO, get_it, BLoC, Dio, Hive, Firebase, permissions, background service.
- For **Flutter analysis**: the included rules enforce const usage, final locals, trailing commas, package imports, and strict inference; CI runs `flutter analyze` before merge.
- For **GitHub runners**: the workflow runs on every PR and push to main; no merge until format and analyze pass and tests pass.
- When adding new packages to the starter, add them to this prompt and to `pubspec.yaml` in the prompt section.

---

## Implementation details (reference code)

Below is reference implementation for critical pieces. The AI can generate from the spec above or adapt these.

### AppLogger

```dart
// Usage:
//   final log = AppLogger();
//   log.info('App started');
//   log.error('Failed', error, stackTrace);

import 'package:logger/logger.dart';

class AppLogger {
  final Logger _logger = Logger();
  void info(String message) => _logger.i(message);
  void warn(String message) => _logger.w(message);
  void error(String message, [Object? err, StackTrace? st]) =>
      _logger.e(message, error: err, stackTrace: st);
}
```

### Environment

```dart
// Usage: await Environment.load(); final url = Environment.baseUrl;

import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static late String baseUrl;
  static late bool enableLogging;
  static late int timeoutMs;

  static Future<void> load() async {
    await dotenv.load(fileName: '.env');
    final jsonString = await rootBundle.loadString('env/dev.json');
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    baseUrl = json['API_BASE_URL'] as String? ?? dotenv.env['API_BASE_URL'] ?? '';
    enableLogging = (json['ENABLE_LOGGING'] ?? 'true') == 'true';
    timeoutMs = int.tryParse(json['TIMEOUT_MS']?.toString() ?? '30000') ?? 30000;
  }
}
```

### ApiEndpoints

```dart
// Usage: ApiEndpoints.login, ApiEndpoints.refreshToken

class ApiEndpoints {
  static const login = '/auth/login';
  static const refreshToken = '/auth/refresh';
  static const ssoToken = '/sso/token';
  static const ssoAuthorize = '/sso/authorize';
}
```

### FlavorConfig (SSO-ready)

```dart
// Usage: FlavorConfig.values.baseUrl, FlavorConfig.values.ssoUrl

enum Flavor { dev, staging, prod }

class FlavorConfig {
  static Flavor? appFlavor;
  static FlavorValues get values =>
      _values[appFlavor] ?? FlavorValues.unknown();

  static final Map<Flavor, FlavorValues> _values = {
    Flavor.dev: FlavorValues(
      baseUrl: 'https://api.dev.example.com/',
      ssoUrl: 'https://sso.dev.example.com/oauth/authorize?...',
      logoutUrl: 'https://sso.dev.example.com/logout?...',
      ssoRegister: 'https://sso.dev.example.com/oauth/authorize?prompt=register&...',
      editProfileUrl: 'https://sso.dev.example.com/edit-profile?...',
      profilePictureBaseUrl: 'https://sso.dev.example.com/assets/',
    ),
    Flavor.staging: FlavorValues(/* ... */),
    Flavor.prod: FlavorValues(/* ... */),
  };
}

class FlavorValues {
  final String baseUrl;
  final String ssoUrl;
  final String logoutUrl;
  final String ssoRegister;
  final String editProfileUrl;
  final String profilePictureBaseUrl;
  FlavorValues({required this.baseUrl, required this.ssoUrl, required this.logoutUrl,
    required this.ssoRegister, required this.editProfileUrl, required this.profilePictureBaseUrl});
  factory FlavorValues.unknown() => FlavorValues(
    baseUrl: '', ssoUrl: '', logoutUrl: '', ssoRegister: '',
    editProfileUrl: '', profilePictureBaseUrl: '',
  );
}
```

### PermissionService (modern; use prefix import to avoid self-call)

```dart
// Usage:
//   final ok = await permissionService.requestNotification();
//   if (!ok) await permissionService.openAppSettings();

import 'package:permission_handler/permission_handler.dart' as ph;

class PermissionService {
  Future<bool> requestNotification() async =>
      _request(ph.Permission.notification);
  Future<bool> requestLocation() async => _request(ph.Permission.location);
  Future<bool> requestCamera() async => _request(ph.Permission.camera);

  Future<bool> _request(ph.Permission permission) async {
    var status = await permission.status;
    if (status.isGranted || status.isLimited || status.isProvisional) return true;
    if (status.isDenied) {
      status = await permission.request();
      return status.isGranted || status.isLimited || status.isProvisional;
    }
    return false;
  }

  Future<void> openAppSettings() => ph.openAppSettings();
}
```

### SecureStorageService

```dart
// Usage: await secureStorage.saveAccessToken('token'); final t = await secureStorage.readAccessToken();

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final _storage = const FlutterSecureStorage();
  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  Future<void> saveAccessToken(String token) =>
      _storage.write(key: _accessTokenKey, value: token);
  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);
  Future<void> saveRefreshToken(String token) =>
      _storage.write(key: _refreshTokenKey, value: token);
  Future<String?> readRefreshToken() => _storage.read(key: _refreshTokenKey);
  Future<void> clear() => _storage.deleteAll();
}
```

### HiveService

```dart
// Usage: await hiveService.init(); hiveService.put('key', value); hiveService.get<T>('key');

import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const _boxName = 'app_cache';
  late Box _box;
  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(_boxName);
  }
  Future<void> put(String key, dynamic value) => _box.put(key, value);
  T? get<T>(String key) => _box.get(key);
  Future<void> clear() => _box.clear();
}
```

### Bootstrap (main.dart)

```dart
// Usage: void main() async => await bootstrap();

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Environment.load();
  await Firebase.initializeApp();
  await Hive.initFlutter();
  await configureDependencies();
  await getIt<PushNotificationService>().initialize();
  await getIt<BackgroundTaskService>().initialize();
  runApp(const App());
}
```

Wrap in runZonedGuarded and forward errors to CrashService for production.
