# AGENTS.md

Guidance for AI coding agents working in this repository.

## Project Overview

`flutter_starter_app` is a production-ready, modular Flutter starter application (Dart SDK `>=3.10.0 <4.0.0`).
Every module is designed to be **independently removable** without breaking the rest of the codebase. Core bootstrap only initializes services that are registered in dependency injection.

## Architecture & Directory Structure

Follow Clean Architecture with a feature-based layout:

- `lib/main.dart` — App bootstrap (`WidgetsFlutterBinding.ensureInitialized`, `Environment.load`, optional `Firebase.initializeApp`, `Hive.initFlutter`, `configureDependencies`, optional service initialization, and `runZonedGuarded` forwarding uncaught errors to `CrashService`).
- `lib/app/` — App shell (`app.dart`), `GoRouter` setup (`router.dart`), and theming (`theme/app_theme.dart`).
- `lib/core/` — Shared infrastructure:
  - `config/` — `environment.dart`, `api_endpoints.dart`, `flavor_config.dart` (`Flavor` enum + `FlavorValues` for `baseUrl` and SSO URLs).
  - `constants/` — `app_constants.dart`, `env_keys.dart`.
  - `di/` — `injection.dart` (`get_it` registration, plus `*.config.dart` if `injectable` is used).
  - `error/` — `failure.dart`, `result.dart`.
  - `logging/` — `app_logger.dart`.
  - `network/` — `dio_client.dart`, `network_info.dart`, `web_socket_service.dart`, `api_response.dart`, `pagination.dart`, and `interceptors/`.
  - `permissions/` — `permission_service.dart` (uses `permission_handler` with `as ph` prefix so `openAppSettings()` calls `ph.openAppSettings()` without recursion).
  - `platform/` — `device_info_service.dart`.
  - `storage/` — `secure_storage_service.dart` (tokens), `hive_service.dart` (cache), `prefs_service.dart` (simple preferences).
  - `utils/` — `debounce.dart`, `time_utils.dart`, `isolate_utils.dart`, `app_lifecycle_observer.dart`, `responsive.dart`.
- `lib/features/<feature>/` — Feature modules split into `data/`, `domain/`, and `presentation/` (BLoC + UI).
- `lib/services/` — Optional, removable platform/feature services (`analytics/`, `background/`, `crash/`, `force_update/`, `push/`, `sso/`).
- `lib/shared/` — Reusable `widgets/`, `extensions/`, and `services/` (e.g., `snackbar_service.dart`).
- `lib/l10n/` — ARB localization files (`app_en.arb`, `app_am.arb`) and generated localization classes.
- `env/` — Environment JSON files (`dev.json`, `staging.json`, `prod.json`) loaded alongside `.env`.
- `test/` & `integration_test/` — Unit, widget, and integration tests mirroring `lib/`.

## Key Conventions & Rules

1. **Usage examples at top of utilities and services**: Every utility and service file must include a top-of-file comment block showing a concise usage example.
2. **Separation of concerns**: Keep all services and repositories free of UI dependencies (`BuildContext`, widgets, dialogs). All services must be injectable and unit-testable.
3. **Modularity**:
   - Optional modules (Firebase Analytics/Crashlytics/Messaging, background tasks, SSO, WebSocket, Hive, `injectable`, `retrofit`, force update) must remain decoupled.
   - Never assume an optional service is registered at startup unless it is wired in `lib/core/di/injection.dart` and `lib/main.dart`.
   - When adding or removing a module, update `lib/core/di/injection.dart`, `pubspec.yaml`, and `README.md` removal docs accordingly.
4. **Heavy work off the main thread**: Use `IsolateUtils.runInIsolate` (or native code in background dispatchers) for heavy CPU work such as large JSON parsing or image processing.
5. **Security & logging**: Never log sensitive headers, tokens, or credentials in `LoggingInterceptor` or `AppLogger`. Store auth tokens in `SecureStorageService`, not `SharedPreferences` or `Hive`.
6. **Generated files**: Do not hand-edit `*.g.dart`, `*.freezed.dart`, `*.config.dart`, `*.mocks.dart`, or generated `lib/l10n/app_localizations*.dart` files; regenerate them via `make gen` or `make l10n`.

## Static Analysis & Code Style (`analysis_options.yaml`)

All code must pass `flutter analyze` with zero warnings or errors:

- `strict-casts: true` and `strict-inference: true` are enabled.
- `always_use_package_imports: true` (use `package:flutter_starter_app/...` instead of relative imports in `lib/`).
- `prefer_single_quotes: true` and `directives_ordering: true`.
- `prefer_const_constructors`, `prefer_const_declarations`, `prefer_final_locals`, `prefer_final_in_for_each`.
- `sort_constructors_first`, `sort_child_properties_last`, `use_key_in_widget_constructors`, `use_super_parameters`.
- `avoid_print`, `avoid_dynamic_calls`, `cancel_subscriptions`, `close_sinks`, `unawaited_futures`, `unnecessary_await_in_return`.

## Common Commands

Prefer the `Makefile` targets (or their underlying `flutter`/`dart` commands):

- **Install dependencies**: `make get` (`flutter pub get`)
- **Format code**: `make format` (`dart format .`)
- **Static analysis**: `make analyze` (`flutter analyze`)
- **Run tests**: `make test` (`flutter test`)
- **Full pre-PR check**: `make check` (runs format, analyze, and test)
- **Code generation**: `make gen` (`dart run build_runner build --delete-conflicting-outputs`)
- **Localizations**: `make l10n` (`flutter gen-l10n`)

## CI & Verification Expectations

GitHub Actions (`.github/workflows/flutter_ci.yml`) and `lefthook.yml` enforce:

1. `dart format --output=none --set-exit-if-changed .`
2. `flutter analyze`
3. `flutter test --test-randomize-ordering-seed random`

Always run formatting, `flutter analyze`, and relevant `flutter test` suites after making code changes. When adding a new feature, include unit tests for its BLoC (`bloc_test` + `mocktail`) and repository.
