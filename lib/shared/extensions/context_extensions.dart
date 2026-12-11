/// Context Extensions
///
/// Useful extensions on BuildContext for cleaner code.
///
/// ## Usage:
/// ```dart
/// // Theme
/// final colors = context.colorScheme;
/// final textStyles = context.textTheme;
///
/// // Media query
/// final width = context.screenWidth;
/// final height = context.screenHeight;
/// final isSmallScreen = context.isSmallScreen;
///
/// // Show snackbar
/// context.showSnackBar('Message');
/// context.showErrorSnackBar('Error occurred');
/// context.showSuccessSnackBar('Success!');
/// ```
library;

import 'package:flutter/material.dart';

/// Extensions on BuildContext
extension ContextExtensions on BuildContext {
  // ─────────────────────────────────────────────────────────────────────────
  // Theme
  // ─────────────────────────────────────────────────────────────────────────

  /// Get current theme
  ThemeData get theme => Theme.of(this);

  /// Get color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Get text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Check if dark mode
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  // ─────────────────────────────────────────────────────────────────────────
  // Media Query
  // ─────────────────────────────────────────────────────────────────────────

  /// Get media query data
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Get screen width
  double get screenWidth => mediaQuery.size.width;

  /// Get screen height
  double get screenHeight => mediaQuery.size.height;

  /// Get device pixel ratio
  double get devicePixelRatio => mediaQuery.devicePixelRatio;

  /// Get view padding (safe area)
  EdgeInsets get viewPadding => mediaQuery.viewPadding;

  /// Get view insets (keyboard)
  EdgeInsets get viewInsets => mediaQuery.viewInsets;

  /// Check if keyboard is visible
  bool get isKeyboardVisible => mediaQuery.viewInsets.bottom > 0;

  // ─────────────────────────────────────────────────────────────────────────
  // Screen Size Helpers
  // ─────────────────────────────────────────────────────────────────────────

  /// Check if small screen (< 600)
  bool get isSmallScreen => screenWidth < 600;

  /// Check if medium screen (600 - 1024)
  bool get isMediumScreen => screenWidth >= 600 && screenWidth < 1024;

  /// Check if large screen (>= 1024)
  bool get isLargeScreen => screenWidth >= 1024;

  /// Check if portrait orientation
  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;

  /// Check if landscape orientation
  bool get isLandscape => mediaQuery.orientation == Orientation.landscape;

  // ─────────────────────────────────────────────────────────────────────────
  // Snackbar
  // ─────────────────────────────────────────────────────────────────────────

  /// Show a snackbar
  void showSnackBar(
    String message, {
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: action,
      ),
    );
  }

  /// Show an error snackbar
  void showErrorSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: colorScheme.error,
      ),
    );
  }

  /// Show a success snackbar
  void showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  /// Hide current snackbar
  void hideSnackBar() {
    ScaffoldMessenger.of(this).hideCurrentSnackBar();
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Focus
  // ─────────────────────────────────────────────────────────────────────────

  /// Unfocus current focus
  void unfocus() {
    FocusScope.of(this).unfocus();
  }
}
