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
import 'package:flutter_localizations/flutter_localizations.dart';
// import 'package:flutter_bloc/flutter_bloc.dart'; // Uncomment when adding BLoCs

import 'package:twof_starter_flutter/app/router.dart';
import 'package:twof_starter_flutter/app/theme/app_theme.dart';
import 'package:twof_starter_flutter/core/config/flavor_config.dart';
import 'package:twof_starter_flutter/core/di/injection.dart';
import 'package:twof_starter_flutter/l10n/app_localizations.dart';
import 'package:twof_starter_flutter/services/analytics/analytics_service.dart';
import 'package:twof_starter_flutter/shared/services/snackbar_service.dart';
import 'package:twof_starter_flutter/shared/widgets/connectivity_banner.dart';

/// Root application widget.
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    // Note: Wrap with MultiBlocProvider when you have global BLoCs:
    // return MultiBlocProvider(
    //   providers: [
    //     BlocProvider(create: (_) => getIt<AuthBloc>()),
    //     BlocProvider(create: (_) => getIt<ThemeBloc>()),
    //   ],
    //   child: _buildMaterialApp(),
    // );
    return _buildMaterialApp();
  }

  Widget _buildMaterialApp() {
    return MaterialApp.router(
      // App info
      title: FlavorConfig.appTitle,
      debugShowCheckedModeBanner: false,

      // Global snackbar key (for showing snackbars without context)
      scaffoldMessengerKey: SnackbarService.messengerKey,

      // Router
      routerConfig: AppRouter.router,

      // Theme
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,

      // Localization
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,

      // Builder - wraps all pages with global widgets
      builder: (context, child) {
        return _AppBuilder(child: child);
      },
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
