/// App Widget
///
/// Root widget of the application.
/// Configures MaterialApp with router, theme, and global providers.
///
/// ## Usage:
/// ```dart
/// runApp(const App());
/// ```
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_starter_app/app/router.dart';
import 'package:flutter_starter_app/app/theme/app_theme.dart';
import 'package:flutter_starter_app/core/common/bloc/internet_connection_bloc/connectivity_bloc.dart';
import 'package:flutter_starter_app/core/common/bloc/language_bloc/language_bloc.dart';
import 'package:flutter_starter_app/core/common/bloc/language_bloc/language_state.dart';
import 'package:flutter_starter_app/core/common/bloc/theme_bloc/theme_bloc.dart';
import 'package:flutter_starter_app/core/common/bloc/theme_bloc/theme_state.dart';
import 'package:flutter_starter_app/core/config/flavor_config.dart';
import 'package:flutter_starter_app/core/di/injection.dart';
import 'package:flutter_starter_app/l10n/app_localizations.dart';
import 'package:flutter_starter_app/services/analytics/analytics_service.dart';
import 'package:flutter_starter_app/shared/services/snackbar_service.dart';
import 'package:flutter_starter_app/shared/widgets/connectivity_banner.dart';

/// Root application widget.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<ConnectivityBloc>()),
        BlocProvider(create: (_) => getIt<LanguageBloc>()),
        BlocProvider(create: (_) => getIt<ThemeBloc>()),
      ],
      child: _buildMaterialApp(),
    );
  }

  Widget _buildMaterialApp() {
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, languageState) => BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) => ScreenUtilInit(
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) => MaterialApp.router(
            // App info
            title: FlavorConfig.appTitle,
            debugShowCheckedModeBanner: false,

            // Global snackbar key (for showing snackbars without context)
            scaffoldMessengerKey: SnackbarService.messengerKey,

            // Router
            routerConfig: AppRouter.router,

            // Theme
            theme: themeState.useHighContrast
                ? AppTheme.lightHighContrast
                : AppTheme.lightTheme,
            darkTheme: themeState.useHighContrast
                ? AppTheme.darkHighContrast
                : AppTheme.darkTheme,
            themeMode: themeState.themeMode,

            // Localization
            locale: languageState.locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,

            // Builder - wraps all pages with global widgets
            builder: (context, child) {
              return _AppBuilder(child: child);
            },
          ),
        ),
      ),
    );
  }
}

/// App builder for global configurations.
class _AppBuilder extends StatelessWidget {
  const _AppBuilder({required this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Unfocus any text field when tapping outside
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: ConnectivityBanner(
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}

/// Get analytics observer for navigation tracking.
/// Use this in MaterialApp.router's routerConfig.
NavigatorObserver get analyticsObserver {
  if (isRegistered<AnalyticsService>()) {
    return getIt<AnalyticsService>().observer;
  }
  return NavigatorObserver();
}
