/// Responsive Utilities
///
/// Helpers for building adaptive layouts that work on phones and tablets.
/// Provides screen breakpoints, responsive builder, and sizing helpers.
///
/// ## Usage:
/// ```dart
/// // Check screen type
/// if (Responsive.isMobile(context)) { ... }
/// if (Responsive.isTablet(context)) { ... }
///
/// // Use responsive builder
/// ResponsiveBuilder(
///   mobile: (context) => MobileLayout(),
///   tablet: (context) => TabletLayout(),
///   desktop: (context) => DesktopLayout(),
/// )
///
/// // Get responsive value based on screen
/// final padding = Responsive.value<double>(
///   context,
///   mobile: 16,
///   tablet: 24,
///   desktop: 32,
/// );
/// ```
library;

import 'package:flutter/widgets.dart';

/// Screen breakpoints.
class Breakpoints {
  Breakpoints._();

  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
}

/// Responsive utility class.
class Responsive {
  Responsive._();

  /// Current screen width.
  static double screenWidth(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  /// Current screen height.
  static double screenHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height;

  /// Whether the screen is mobile-sized.
  static bool isMobile(BuildContext context) =>
      screenWidth(context) < Breakpoints.mobile;

  /// Whether the screen is tablet-sized.
  static bool isTablet(BuildContext context) {
    final width = screenWidth(context);
    return width >= Breakpoints.mobile && width < Breakpoints.desktop;
  }

  /// Whether the screen is desktop-sized.
  static bool isDesktop(BuildContext context) =>
      screenWidth(context) >= Breakpoints.desktop;

  /// Returns a value based on the current screen size.
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Returns responsive horizontal padding.
  static double horizontalPadding(BuildContext context) {
    return value<double>(context, mobile: 16, tablet: 24, desktop: 32);
  }

  /// Returns responsive grid cross-axis count.
  static int gridColumns(BuildContext context) {
    return value<int>(context, mobile: 2, tablet: 3, desktop: 4);
  }
}

/// Widget that builds different layouts based on screen size.
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final WidgetBuilder mobile;
  final WidgetBuilder? tablet;
  final WidgetBuilder? desktop;

  @override
  Widget build(BuildContext context) {
    if (Responsive.isDesktop(context) && desktop != null) {
      return desktop!(context);
    }
    if (Responsive.isTablet(context) && tablet != null) {
      return tablet!(context);
    }
    return mobile(context);
  }
}
