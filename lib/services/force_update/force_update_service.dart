/// Force Update Service
///
/// Checks if the app needs to be updated by comparing versions.
/// Shows a dialog that forces or suggests update.
///
/// ## How it works:
/// 1. On app start, call `checkForUpdate()`
/// 2. It fetches minimum required version from your API
/// 3. Compares with current app version
/// 4. Shows blocking dialog if update is required
///
/// ## Usage:
/// ```dart
/// // In main.dart or splash page:
/// final forceUpdate = getIt<ForceUpdateService>();
/// await forceUpdate.checkForUpdate();
///
/// // With custom version check:
/// await forceUpdate.checkForUpdate(
///   currentVersion: '1.0.0',
///   minimumVersion: '1.1.0',
///   storeUrl: 'https://apps.apple.com/app/id123456',
/// );
/// ```
///
/// ## To Remove:
/// 1. Delete this file and services/force_update folder
/// 2. Remove `url_launcher` from pubspec.yaml (if not used elsewhere)
/// 3. Remove registration from injection.dart
library;

import 'package:flutter/material.dart';
import 'package:twof_starter_flutter/app/router.dart';
import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:twof_starter_flutter/core/platform/device_info_service.dart';
import 'package:url_launcher/url_launcher.dart';

/// Service to check and enforce app updates.
class ForceUpdateService {
  ForceUpdateService({
    required DeviceInfoService deviceInfoService,
    AppLogger? logger,
  })  : _deviceInfo = deviceInfoService,
        _logger = logger ?? AppLogger();

  final DeviceInfoService _deviceInfo;
  final AppLogger _logger;

  /// Check if update is required.
  ///
  /// [minimumVersion] - fetch this from your API or remote config.
  /// [storeUrl] - URL to the app store for this platform.
  /// [forceUpdate] - if true, user cannot dismiss the dialog.
  Future<void> checkForUpdate({
    String? currentVersion,
    required String minimumVersion,
    required String storeUrl,
    bool forceUpdate = true,
  }) async {
    final current = currentVersion ?? _deviceInfo.appVersion;

    _logger.info(
      'Version check: current=$current, minimum=$minimumVersion',
    );

    if (_isVersionLessThan(current, minimumVersion)) {
      _logger.warn('App update required: $current < $minimumVersion');
      await _showUpdateDialog(
        storeUrl: storeUrl,
        force: forceUpdate,
      );
    }
  }

  /// Compare two semantic version strings.
  /// Returns true if [current] < [minimum].
  bool _isVersionLessThan(String current, String minimum) {
    final currentParts = current.split('.').map(int.tryParse).toList();
    final minimumParts = minimum.split('.').map(int.tryParse).toList();

    for (var i = 0; i < minimumParts.length; i++) {
      final currentPart = i < currentParts.length ? (currentParts[i] ?? 0) : 0;
      final minimumPart = minimumParts[i] ?? 0;

      if (currentPart < minimumPart) return true;
      if (currentPart > minimumPart) return false;
    }
    return false;
  }

  Future<void> _showUpdateDialog({
    required String storeUrl,
    bool force = true,
  }) async {
    final context = AppRouter.navigatorKey.currentContext;
    if (context == null) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: !force,
      builder: (context) => PopScope(
        canPop: !force,
        child: AlertDialog(
          title: const Text('Update Available'),
          content: const Text(
            'A new version of the app is available. '
            'Please update to continue.',
          ),
          actions: [
            if (!force)
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Later'),
              ),
            FilledButton(
              onPressed: () => _openStore(storeUrl),
              child: const Text('Update Now'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openStore(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
