.PHONY: help get clean analyze format test build-dev build-staging build-prod \
       build-runner icons splash gen lint fix hooks

# ─────────────────────────────────────────────────────────────────────────────
# Help
# ─────────────────────────────────────────────────────────────────────────────

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

# ─────────────────────────────────────────────────────────────────────────────
# Setup
# ─────────────────────────────────────────────────────────────────────────────

get: ## Install dependencies
	flutter pub get

clean: ## Clean build artifacts
	flutter clean && flutter pub get

hooks: ## Install git hooks (lefthook)
	lefthook install

# ─────────────────────────────────────────────────────────────────────────────
# Code Quality
# ─────────────────────────────────────────────────────────────────────────────

analyze: ## Run static analysis
	flutter analyze

lint: analyze ## Alias for analyze

format: ## Format all Dart files
	dart format .

fix: ## Apply auto-fixes
	dart fix --apply

check: format analyze test ## Run format, analyze, and test

# ─────────────────────────────────────────────────────────────────────────────
# Testing
# ─────────────────────────────────────────────────────────────────────────────

test: ## Run unit tests
	flutter test

test-coverage: ## Run tests with coverage
	flutter test --coverage

test-integration: ## Run integration tests
	flutter test integration_test/app_test.dart

# ─────────────────────────────────────────────────────────────────────────────
# Code Generation
# ─────────────────────────────────────────────────────────────────────────────

gen: ## Run build_runner (freezed, json_serializable, etc.)
	dart run build_runner build --delete-conflicting-outputs

gen-watch: ## Run build_runner in watch mode
	dart run build_runner watch --delete-conflicting-outputs

# ─────────────────────────────────────────────────────────────────────────────
# Assets
# ─────────────────────────────────────────────────────────────────────────────

icons: ## Generate app icons (requires assets/app_icon.png)
	dart run flutter_launcher_icons

splash: ## Generate native splash (requires assets/splash_logo.png)
	dart run flutter_native_splash:create

l10n: ## Generate localizations
	flutter gen-l10n

# ─────────────────────────────────────────────────────────────────────────────
# Build
# ─────────────────────────────────────────────────────────────────────────────

build-dev-apk: ## Build dev APK
	flutter build apk --debug --dart-define=FLAVOR=dev

build-staging-apk: ## Build staging APK
	flutter build apk --release --dart-define=FLAVOR=staging

build-prod-apk: ## Build production APK
	flutter build apk --release --dart-define=FLAVOR=prod

build-prod-appbundle: ## Build production App Bundle (Play Store)
	flutter build appbundle --release --dart-define=FLAVOR=prod

build-prod-ios: ## Build production iOS (requires macOS)
	flutter build ios --release --dart-define=FLAVOR=prod

build-dev-ipa: ## Build dev IPA (requires macOS)
	flutter build ipa --release --dart-define-from-file=env/dev.json

build-staging-ipa: ## Build staging IPA (requires macOS)
	flutter build ipa --release --dart-define-from-file=env/staging.json

build-prod-ipa: ## Build production IPA (requires macOS)
	flutter build ipa --release --dart-define-from-file=env/prod.json

# ─────────────────────────────────────────────────────────────────────────────
# Run
# ─────────────────────────────────────────────────────────────────────────────

run-dev: ## Run app in dev mode
	flutter run --dart-define=FLAVOR=dev

run-staging: ## Run app in staging mode
	flutter run --dart-define=FLAVOR=staging

run-prod: ## Run app in production mode
	flutter run --release --dart-define=FLAVOR=prod
