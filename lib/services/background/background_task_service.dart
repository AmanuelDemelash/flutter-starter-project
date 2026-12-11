/// Background Task Service
///
/// Handles background tasks using WorkManager.
/// Schedules periodic and one-off tasks that run even when app is closed.
///
/// ## Usage:
/// ```dart
/// final backgroundService = getIt<BackgroundTaskService>();
///
/// // Initialize (call once at app startup)
/// await backgroundService.initialize();
///
/// // Register periodic sync task (every 6 hours)
/// await backgroundService.registerSyncTask();
///
/// // Register one-off task
/// await backgroundService.registerOneOffTask(
///   'upload_data',
///   inputData: {'file': 'path/to/file'},
/// );
///
/// // Cancel a task
/// await backgroundService.cancelTask('sync_task');
///
/// // Cancel all tasks
/// await backgroundService.cancelAllTasks();
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file
/// 2. Remove `workmanager` from pubspec.yaml
/// 3. Remove BackgroundTaskService registration from injection.dart
library;

import 'package:twof_starter_flutter/core/constants/app_constants.dart';
import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:workmanager/workmanager.dart';

/// Service for managing background tasks with WorkManager.
class BackgroundTaskService {
  BackgroundTaskService({AppLogger? logger}) : _logger = logger ?? AppLogger();

  final AppLogger _logger;
  final Workmanager _workmanager = Workmanager();

  // Task identifiers
  static const String syncTaskName = 'sync_task';
  static const String uploadTaskName = 'upload_task';

  // ─────────────────────────────────────────────────────────────────────────
  // Initialization
  // ─────────────────────────────────────────────────────────────────────────

  /// Initialize WorkManager.
  /// Call this once at app startup.
  Future<void> initialize() async {
    await _workmanager.initialize(
      callbackDispatcher,
    );
    _logger.info('BackgroundTaskService initialized');
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Task Registration
  // ─────────────────────────────────────────────────────────────────────────

  /// Register periodic sync task.
  /// Runs every [AppConstants.backgroundSyncInterval].
  Future<void> registerSyncTask() async {
    await _workmanager.registerPeriodicTask(
      AppConstants.syncTaskId,
      syncTaskName,
      frequency: AppConstants.backgroundSyncInterval,
      constraints: Constraints(
        networkType: NetworkType.connected,
        requiresBatteryNotLow: true,
      ),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );
    _logger.info('Periodic sync task registered');
  }

  /// Register a one-off background task.
  Future<void> registerOneOffTask(
    String taskName, {
    Map<String, dynamic>? inputData,
    Duration? initialDelay,
    Constraints? constraints,
  }) async {
    final uniqueName = '${taskName}_${DateTime.now().millisecondsSinceEpoch}';

    await _workmanager.registerOneOffTask(
      uniqueName,
      taskName,
      inputData: inputData,
      initialDelay: initialDelay ?? Duration.zero,
      constraints: constraints ??
          Constraints(
            networkType: NetworkType.connected,
          ),
    );
    _logger.info('One-off task registered: $taskName');
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Task Cancellation
  // ─────────────────────────────────────────────────────────────────────────

  /// Cancel a specific task by unique name.
  Future<void> cancelTask(String uniqueName) async {
    await _workmanager.cancelByUniqueName(uniqueName);
    _logger.info('Task cancelled: $uniqueName');
  }

  /// Cancel all registered tasks.
  Future<void> cancelAllTasks() async {
    await _workmanager.cancelAll();
    _logger.info('All tasks cancelled');
  }
}

/// Callback dispatcher for WorkManager.
/// Must be a top-level function.
///
/// This is called when a background task runs.
/// Add your task logic here based on task name.
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    try {
      switch (taskName) {
        case BackgroundTaskService.syncTaskName:
          await _handleSyncTask(inputData);
          break;
        case BackgroundTaskService.uploadTaskName:
          await _handleUploadTask(inputData);
          break;
        default:
          // Unknown task
          break;
      }
      return true;
    } catch (e) {
      // Task failed
      return false;
    }
  });
}

/// Handle sync task.
/// Runs in a separate isolate, so can't use getIt or other services directly.
Future<void> _handleSyncTask(Map<String, dynamic>? inputData) async {
  // Implement sync logic here
  // Example: fetch updates, sync local data, etc.
  // Note: This runs in background isolate
}

/// Handle upload task.
Future<void> _handleUploadTask(Map<String, dynamic>? inputData) async {
  // Implement upload logic here
  // Example: upload pending files, sync offline changes, etc.
}
