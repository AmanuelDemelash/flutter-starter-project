/// Logging Interceptor
///
/// Logs HTTP requests and responses for debugging.
/// Masks sensitive data like auth tokens.
///
/// ## Usage:
/// ```dart
/// // Added automatically by DioClient when logging is enabled
/// if (Environment.enableLogging) {
///   dio.interceptors.add(LoggingInterceptor());
/// }
///
/// // Output example:
/// // ┌─ REQUEST ─────────────────────────────
/// // │ POST /auth/login
/// // │ Headers: Content-Type: application/json
/// // │ Body: {email: user@example.com, password: ***}
/// // └───────────────────────────────────────
/// ```
library;

import 'package:dio/dio.dart';

import 'package:twof_starter_flutter/core/logging/app_logger.dart';

/// Interceptor for logging HTTP requests and responses.
class LoggingInterceptor extends Interceptor {
  LoggingInterceptor({AppLogger? logger}) : _logger = logger ?? AppLogger();

  final AppLogger _logger;

  // Headers to mask in logs
  static const _sensitiveHeaders = ['authorization', 'cookie', 'set-cookie'];

  // Body keys to mask
  static const _sensitiveKeys = ['password', 'token', 'secret', 'api_key'];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final buffer = StringBuffer()
      ..writeln('┌─ REQUEST ─────────────────────────────')
      ..writeln('│ ${options.method} ${options.uri}')
      ..writeln('│ Headers: ${_maskHeaders(options.headers)}');

    if (options.data != null) {
      buffer.writeln('│ Body: ${_maskBody(options.data)}');
    }

    buffer.writeln('└───────────────────────────────────────');
    _logger.debug(buffer.toString());

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final buffer = StringBuffer()
      ..writeln('┌─ RESPONSE ────────────────────────────')
      ..writeln('│ ${response.statusCode} ${response.requestOptions.uri}')
      ..writeln('│ Data: ${_truncateResponse(response.data)}')
      ..writeln('└───────────────────────────────────────');

    _logger.debug(buffer.toString());

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final buffer = StringBuffer()
      ..writeln('┌─ ERROR ───────────────────────────────')
      ..writeln('│ ${err.type} ${err.requestOptions.uri}')
      ..writeln('│ Status: ${err.response?.statusCode}')
      ..writeln('│ Message: ${err.message}');

    if (err.response?.data != null) {
      buffer.writeln('│ Data: ${_truncateResponse(err.response?.data)}');
    }

    buffer.writeln('└───────────────────────────────────────');
    _logger.error(buffer.toString());

    handler.next(err);
  }

  /// Mask sensitive headers
  Map<String, dynamic> _maskHeaders(Map<String, dynamic> headers) {
    final masked = <String, dynamic>{};
    headers.forEach((key, value) {
      if (_sensitiveHeaders.contains(key.toLowerCase())) {
        masked[key] = '***';
      } else {
        masked[key] = value;
      }
    });
    return masked;
  }

  /// Mask sensitive body fields
  dynamic _maskBody(dynamic data) {
    if (data is Map<String, dynamic>) {
      final masked = <String, dynamic>{};
      data.forEach((key, value) {
        if (_sensitiveKeys.any((k) => key.toLowerCase().contains(k))) {
          masked[key] = '***';
        } else if (value is Map<String, dynamic>) {
          masked[key] = _maskBody(value);
        } else {
          masked[key] = value;
        }
      });
      return masked;
    }
    return data;
  }

  /// Truncate long responses for logging
  String _truncateResponse(dynamic data) {
    final str = data.toString();
    const maxLength = 500;
    if (str.length > maxLength) {
      return '${str.substring(0, maxLength)}... [truncated]';
    }
    return str;
  }
}
