/// Error Interceptor
///
/// Maps Dio errors to clearer, more specific exceptions.
/// Handles timeouts, connection errors, and server errors.
///
/// ## Usage:
/// ```dart
/// // Added automatically by DioClient
/// dio.interceptors.add(ErrorInterceptor());
///
/// // Errors are now more descriptive
/// try {
///   await dioClient.get('/data');
/// } on DioException catch (e) {
///   // e.message now contains clear error description
/// }
/// ```
library;

import 'package:dio/dio.dart';

/// Interceptor for mapping and improving error messages.
class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    DioException mappedError;

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
        mappedError = DioException(
          requestOptions: err.requestOptions,
          error: 'Connection timed out. Please check your internet connection.',
          type: err.type,
          response: err.response,
        );
        break;

      case DioExceptionType.sendTimeout:
        mappedError = DioException(
          requestOptions: err.requestOptions,
          error: 'Send timeout. Please try again.',
          type: err.type,
          response: err.response,
        );
        break;

      case DioExceptionType.receiveTimeout:
        mappedError = DioException(
          requestOptions: err.requestOptions,
          error: 'Server is taking too long to respond. Please try again.',
          type: err.type,
          response: err.response,
        );
        break;

      case DioExceptionType.connectionError:
        mappedError = DioException(
          requestOptions: err.requestOptions,
          error: 'No internet connection. Please check your network.',
          type: err.type,
          response: err.response,
        );
        break;

      case DioExceptionType.badResponse:
        mappedError = _handleBadResponse(err);
        break;

      case DioExceptionType.cancel:
        mappedError = DioException(
          requestOptions: err.requestOptions,
          error: 'Request was cancelled.',
          type: err.type,
          response: err.response,
        );
        break;

      case DioExceptionType.badCertificate:
        mappedError = DioException(
          requestOptions: err.requestOptions,
          error: 'Invalid SSL certificate.',
          type: err.type,
          response: err.response,
        );
        break;

      case DioExceptionType.unknown:
        mappedError = DioException(
          requestOptions: err.requestOptions,
          error: err.message ?? 'An unexpected error occurred.',
          type: err.type,
          response: err.response,
        );
    }

    handler.next(mappedError);
  }

  DioException _handleBadResponse(DioException err) {
    final statusCode = err.response?.statusCode;
    String message;

    switch (statusCode) {
      case 400:
        message =
            _extractServerMessage(err) ??
            'Bad request. Please check your input.';
        break;
      case 401:
        message = 'Session expired. Please login again.';
        break;
      case 403:
        message = 'You do not have permission to access this resource.';
        break;
      case 404:
        message = 'The requested resource was not found.';
        break;
      case 409:
        message =
            _extractServerMessage(err) ??
            'Conflict. The resource already exists.';
        break;
      case 422:
        message =
            _extractServerMessage(err) ??
            'Validation failed. Please check your input.';
        break;
      case 429:
        message = 'Too many requests. Please try again later.';
        break;
      case 500:
        message = 'Server error. Please try again later.';
        break;
      case 502:
        message = 'Server is temporarily unavailable. Please try again later.';
        break;
      case 503:
        message = 'Service unavailable. Please try again later.';
        break;
      default:
        message = _extractServerMessage(err) ?? 'Server error ($statusCode).';
    }

    return DioException(
      requestOptions: err.requestOptions,
      error: message,
      type: err.type,
      response: err.response,
    );
  }

  /// Extract error message from server response
  String? _extractServerMessage(DioException err) {
    try {
      final data = err.response?.data;
      if (data is Map<String, dynamic>) {
        // Common error response formats
        return data['message'] as String? ??
            data['error'] as String? ??
            data['error_description'] as String?;
      }
      if (data is String && data.isNotEmpty) {
        return data;
      }
    } catch (_) {
      // Ignore parsing errors
    }
    return null;
  }
}
