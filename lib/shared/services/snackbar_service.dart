/// Global Snackbar / Dialog Service
///
/// Show snackbars and dialogs from anywhere - no BuildContext needed.
/// Works from BLoCs, services, interceptors, etc.
///
/// ## Setup:
/// ```dart
/// // In app.dart, pass the navigator key:
/// MaterialApp.router(
///   scaffoldMessengerKey: SnackbarService.messengerKey,
///   ...
/// )
/// ```
///
/// ## Usage:
/// ```dart
/// // Show success snackbar (from anywhere)
/// SnackbarService.showSuccess('Profile updated');
///
/// // Show error snackbar
/// SnackbarService.showError('Failed to save');
///
/// // Show info snackbar
/// SnackbarService.showInfo('New version available');
///
/// // Show confirmation dialog
/// final confirmed = await DialogService.showConfirmation(
///   title: 'Delete item?',
///   message: 'This action cannot be undone.',
/// );
/// if (confirmed) { ... }
/// ```
library;

import 'package:flutter/material.dart';

import 'package:twof_starter_flutter/app/router.dart';

/// Global snackbar service - no BuildContext needed.
class SnackbarService {
  SnackbarService._();

  /// Key for ScaffoldMessenger - set this on MaterialApp.
  static final GlobalKey<ScaffoldMessengerState> messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  /// Show a success snackbar.
  static void showSuccess(String message) {
    _show(message, backgroundColor: Colors.green.shade700);
  }

  /// Show an error snackbar.
  static void showError(String message) {
    _show(message, backgroundColor: Colors.red.shade700);
  }

  /// Show an info snackbar.
  static void showInfo(String message) {
    _show(message);
  }

  /// Show a warning snackbar.
  static void showWarning(String message) {
    _show(message, backgroundColor: Colors.orange.shade700);
  }

  /// Hide the current snackbar.
  static void hide() {
    messengerKey.currentState?.hideCurrentSnackBar();
  }

  static void _show(
    String message, {
    Color? backgroundColor,
    Duration duration = const Duration(seconds: 3),
    SnackBarAction? action,
  }) {
    messengerKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: backgroundColor,
          duration: duration,
          behavior: SnackBarBehavior.floating,
          action: action,
        ),
      );
  }
}

/// Global dialog service - no BuildContext needed.
class DialogService {
  DialogService._();

  static BuildContext? get _context => AppRouter.navigatorKey.currentContext;

  /// Show a confirmation dialog. Returns true if confirmed.
  static Future<bool> showConfirmation({
    required String title,
    String? message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    bool destructive = false,
  }) async {
    final context = _context;
    if (context == null) return false;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: message != null ? Text(message) : null,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(cancelLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: destructive
                ? FilledButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.error,
                  )
                : null,
            child: Text(confirmLabel),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  /// Show a simple alert dialog.
  static Future<void> showAlert({
    required String title,
    String? message,
    String okLabel = 'OK',
  }) async {
    final context = _context;
    if (context == null) return;

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: message != null ? Text(message) : null,
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(okLabel),
          ),
        ],
      ),
    );
  }
}
