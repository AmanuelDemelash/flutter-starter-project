# Flutter Starter App

A **production-ready, modular Flutter starter app**. This starter provides a solid foundation with best practices, clean architecture, and commonly needed features that can be selectively enabled or removed.

## Documentation

- [Architecture Decisions & Project Documentation](https://flutter-starter-project-doc.vercel.app/docs/architecture-decisions)

## Features

- **Clean Architecture** with feature-based structure
- **BLoC** for state management (with optional Hydrated BLoC for persistence)
- **get_it** for dependency injection
- **Dio** for networking with interceptors (auth, error handling, logging, retry)
- **GoRouter** for navigation with route guards
- **Firebase** integration (Analytics, Crashlytics, Messaging)
- **Background tasks** (WorkManager + flutter_background_service)
- **Secure storage** (flutter_secure_storage, Hive, SharedPreferences)
- **Permission handling** (modern, centralized)
- **WebSocket** for real-time updates
- **Environment configuration** (JSON + dotenv, flavors)
- **Localization** (i18n with ARB files, English + Amharic)
- **Force update** service for enforcing app updates
- **Connectivity banner** (auto-show when offline)
- **Cached network images** with loading/error states
- **Responsive utilities** for phone/tablet/desktop
- **Global snackbar/dialog** service (no BuildContext needed)
- **Error/Empty state widgets** (reusable across screens)
- **Pagination helper** for infinite scroll lists
- **Base API response model** for typed server responses
- **App lifecycle observer** for pause/resume handling
- **Sample BLoC + Repository** pattern as a reference
- **Strict linting** with enforced code style
- **GitHub Actions CI** for automated checks
- **Git hooks** (lefthook) for pre-commit/pre-push checks
- **Makefile** for common build commands
- **Native splash + app icon** configuration

## Getting Started

### Prerequisites

- Flutter 3.22.x or later
- Dart 3.3.0 or later
- Firebase CLI (for Firebase setup)
- Lefthook (for Git hooks)

### Installation

1. Clone this repository or use it as a template

2. Install dependencies:
   ```bash
   make get
   ```

3. Install git hooks:
   ```bash
   make hooks
   ```

4. Set up Firebase (optional):
   ```bash
   flutterfire configure
   ```

5. Run the app:
   ```bash
   make run-dev
   ```

### Available Make Commands

Run `make help` to see all commands:

| Command | Description |
|---------|-------------|
| `make get` | Install dependencies |
| `make clean` | Clean build artifacts |
| `make hooks` | Install git hooks |
| `make analyze` | Run static analysis |
| `make format` | Format all Dart files |
| `make fix` | Apply auto-fixes |
| `make check` | Format + analyze + test |
| `make test` | Run unit tests |
| `make test-coverage` | Run tests with coverage |
| `make gen` | Run build_runner (code gen) |
| `make l10n` | Generate localizations |
| `make icons` | Generate app icons |
| `make splash` | Generate native splash |
| `make run-dev` | Run in dev mode |
| `make run-staging` | Run in staging mode |
| `make build-prod-apk` | Build production APK |
| `make build-prod-appbundle` | Build production AAB |
| `make build-prod-ios` | Build production iOS |
| `make build-dev-ipa` | Build dev IPA |
| `make build-staging-ipa` | Build staging IPA |
| `make build-prod-ipa` | Build production IPA |

### Next Steps

After setting up the project, complete these steps to customize it for your app:

1. **Set up Firebase**
   ```bash
   flutterfire configure
   ```

2. **Uncomment Firebase initialization** in `lib/main.dart`:
   ```dart
   await Firebase.initializeApp(
     options: DefaultFirebaseOptions.currentPlatform,
   );
   ```

3. **Customize theme colors and branding** in `lib/app/theme/app_theme.dart`:
   ```dart
   static const Color primaryColor = Color(0xFF2563EB); // Change to your brand color
   ```

4. **Update environment URLs** in `env/` files for your APIs

5. **Add your app icon** at `assets/app_icon.png` then run `make icons`

6. **Add your splash logo** at `assets/splash_logo.png` then run `make splash`

7. **Review module removal instructions** below if you don't need certain features

### Environment Configuration

The app uses JSON files for environment configuration:

- `env/dev.json` - Development environment
- `env/staging.json` - Staging environment  
- `env/prod.json` - Production environment

Set the flavor in `main.dart`:
```dart
FlavorConfig.appFlavor = Flavor.dev; // or Flavor.staging, Flavor.prod
```

### Localization

Localization is set up with ARB files. To add/edit translations:

1. Edit `lib/l10n/app_en.arb` (English) or `lib/l10n/app_am.arb` (Amharic)
2. Run `make l10n` to regenerate
3. Use in widgets: `AppLocalizations.of(context).login`

To add a new language, create `lib/l10n/app_XX.arb` and run `make l10n`.

## Project Structure

```
lib/
├── app/                    # App-level configuration
│   ├── app.dart           # Root widget (localization, connectivity, snackbar)
│   ├── router.dart        # Navigation routes
│   └── theme/             # Theme configuration
├── core/                   # Core utilities and services
│   ├── config/            # Environment, endpoints, flavors
│   ├── constants/         # App constants
│   ├── di/                # Dependency injection
│   ├── error/             # Error handling (Failure, Result)
│   ├── logging/           # App logger
│   ├── network/           # Dio client, interceptors, WebSocket, pagination
│   ├── permissions/       # Permission handling
│   ├── platform/          # Device info
│   ├── storage/           # Secure storage, Hive, prefs
│   └── utils/             # Utilities (debounce, time, isolate, responsive, lifecycle)
├── features/              # Feature modules
│   ├── auth/              # Authentication feature
│   ├── home/              # Home/dashboard feature
│   └── sample/            # Sample BLoC + Repository pattern (reference)
├── l10n/                  # Localization ARB files
├── services/              # External services
│   ├── analytics/         # Firebase Analytics
│   ├── background/        # Background tasks
│   ├── crash/             # Firebase Crashlytics
│   ├── force_update/      # App version check
│   └── push/              # Push notifications
├── shared/                # Shared widgets and extensions
│   ├── extensions/        # Dart/Flutter extensions
│   ├── services/          # Global snackbar/dialog service
│   └── widgets/           # Reusable widgets (error, empty, cached image, connectivity)
└── main.dart              # Entry point
```

## Removing Features

This starter is modular - you can remove features you don't need:

### Remove Firebase (Analytics, Crashlytics, Push)

1. Delete `lib/services/analytics/`, `lib/services/crash/`, `lib/services/push/`
2. Remove from `pubspec.yaml`:
   - `firebase_core`, `firebase_analytics`, `firebase_crashlytics`, `firebase_messaging`, `flutter_local_notifications`
3. Remove registrations from `lib/core/di/injection.dart`
4. Remove initialization from `lib/main.dart`

### Remove Background Tasks

1. Delete `lib/services/background/`
2. Remove from `pubspec.yaml`: `workmanager`, `flutter_background_service`
3. Remove registrations from `lib/core/di/injection.dart`

### Remove WebSocket

1. Delete `lib/core/network/web_socket_service.dart`
2. Remove from `pubspec.yaml`: `web_socket_channel`
3. Remove registration from `lib/core/di/injection.dart`

### Remove Hive

1. Delete `lib/core/storage/hive_service.dart`
2. Remove from `pubspec.yaml`: `hive`, `hive_flutter`
3. Remove registration from `lib/core/di/injection.dart`
4. Remove `Hive.initFlutter()` from `lib/main.dart`

### Remove Force Update

1. Delete `lib/services/force_update/`
2. Remove from `pubspec.yaml`: `url_launcher`
3. Remove registration from `lib/core/di/injection.dart`

### Remove Localization

1. Delete `lib/l10n/` folder and `l10n.yaml`
2. Remove `flutter_localizations` from `pubspec.yaml`
3. Remove `generate: true` from `flutter:` section in `pubspec.yaml`
4. Remove localization delegates from `lib/app/app.dart`

### Remove Sample Feature

1. Delete `lib/features/sample/`
2. Remove registration from `lib/core/di/injection.dart`

## Running Tests

```bash
# Unit tests
make test

# With coverage
make test-coverage

# Integration tests
make test-integration
```

## Code Quality

### Linting

```bash
make analyze
```

### Formatting

```bash
make format
```

### CI Checks

The GitHub Actions workflow runs on every PR:
- Format check
- Static analysis
- Unit tests

### Git Hooks (Lefthook)

This project uses [Lefthook](https://github.com/evilmartians/lefthook) for Git hooks.

**Install lefthook** (required for new clones):

| Platform | Command |
|----------|---------|
| macOS | `brew install lefthook` |
| Windows | `winget install evilmartians.lefthook` or `scoop install lefthook` |
| Linux (Snap) | `snap install lefthook` |
| Linux (apt) | See [releases](https://github.com/evilmartians/lefthook/releases) |
| Any (npm) | `npm install -g @evilmartians/lefthook` |

**Install hooks** (after installing lefthook):
```bash
make hooks
```

**Hooks configured:**

| Hook | What it does |
|------|--------------|
| `pre-commit` | Checks formatting and runs analysis on staged `.dart` files |
| `pre-push` | Runs full test suite and strict analysis |
| `commit-msg` | Validates commit message follows [Conventional Commits](https://www.conventionalcommits.org/) |

## Customization

### Update Brand Colors

Edit `lib/app/theme/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF2563EB);
```

### Update Flavor URLs

Edit `lib/core/config/flavor_config.dart` with your API URLs, WebSocket URLs, etc.

### Add New Feature

1. Create folder under `lib/features/your_feature/`
2. Copy the `sample/` feature as a reference for BLoC + Repository pattern
3. Register services in `lib/core/di/injection.dart`
4. Add routes in `lib/app/router.dart`

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Ensure tests pass and linting is clean (`make check`)
5. Submit a pull request

## License

This project is licensed under the MIT License.
