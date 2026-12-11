/// App Logger
///
/// Centralized logging utility using the `logger` package.
/// Provides consistent logging across the app with different log levels.
///
/// ## Usage:
/// ```dart
/// final log = AppLogger();
///
/// // Log info messages
/// log.info('App started');
///
/// // Log warnings
/// log.warn('Cache expired');
///
/// // Log errors with optional error and stack trace
/// log.error('Failed to fetch data', error, stackTrace);
///
/// // Log debug messages (dev only)
/// log.debug('Request payload: $data');
/// ```
library;

import 'package:logger/logger.dart';

/// Application logger with different log levels.
class AppLogger {
  AppLogger({Logger? logger}) : _logger = logger ?? Logger();

  final Logger _logger;

  /// Log an info message.
  void info(String message) => _logger.i(message);

  /// Log a warning message.
  void warn(String message) => _logger.w(message);

  /// Log an error message with optional error object and stack trace.
  void error(String message, [Object? error, StackTrace? stackTrace]) =>
      _logger.e(message, error: error, stackTrace: stackTrace);

  /// Log a debug message (shown in debug mode only).
  void debug(String message) => _logger.d(message);

  /// Log a verbose/trace message.
  void verbose(String message) => _logger.t(message);

  /// Log a fatal/critical error.
  void fatal(String message, [Object? error, StackTrace? stackTrace]) =>
      _logger.f(message, error: error, stackTrace: stackTrace);
}
