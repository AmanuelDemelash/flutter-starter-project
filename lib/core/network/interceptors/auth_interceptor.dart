/// Auth Interceptor
///
/// Handles authentication token injection and automatic refresh.
/// Adds Authorization header to requests and refreshes token on 401.
///
/// ## Usage:
/// ```dart
/// // Added automatically by DioClient
/// dio.interceptors.add(AuthInterceptor(secureStorage, dio));
///
/// // Skips auth for public endpoints (login, register, etc.)
/// // Automatically refreshes token on 401 and retries request
/// ```
library;

import 'package:dio/dio.dart';

import 'package:twof_starter_flutter/core/config/api_endpoints.dart';
import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:twof_starter_flutter/core/storage/secure_storage_service.dart';

/// Interceptor for handling authentication tokens.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(
    this._secureStorage,
    this._dio, {
    AppLogger? logger,
  }) : _logger = logger ?? AppLogger();

  final SecureStorageService _secureStorage;
  final Dio _dio;
  final AppLogger _logger;

  bool _isRefreshing = false;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Check if this request should skip auth
    final shouldSkip = ApiEndpoints.shouldSkipAuth(options.path);
    if (shouldSkip) {
      return handler.next(options);
    }

    // Add auth header if token exists
    final token = await _secureStorage.readAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Only handle 401 errors and skip for public endpoints
    if (err.response?.statusCode != 401 ||
        ApiEndpoints.shouldSkipAuth(err.requestOptions.path)) {
      return handler.next(err);
    }

    // Prevent multiple simultaneous refresh attempts
    if (_isRefreshing) {
      return handler.next(err);
    }

    _isRefreshing = true;

    try {
      final refreshed = await _refreshToken();
      _isRefreshing = false;

      if (!refreshed) {
        // Token refresh failed, clear tokens and reject
        await _secureStorage.clearTokens();
        return handler.next(err);
      }

      // Retry the original request with new token
      final newToken = await _secureStorage.readAccessToken();
      err.requestOptions.headers['Authorization'] = 'Bearer $newToken';

      final response = await _dio.fetch<dynamic>(err.requestOptions);
      return handler.resolve(response);
    } catch (e) {
      _isRefreshing = false;
      _logger.error('Token refresh failed', e);
      await _secureStorage.clearTokens();
      return handler.next(err);
    }
  }

  /// Attempt to refresh the access token
  Future<bool> _refreshToken() async {
    final refreshToken = await _secureStorage.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      return false;
    }

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.refreshToken,
        data: {'refresh_token': refreshToken},
        options: Options(
          // Don't add auth header for refresh request
          extra: {'skipAuth': true},
        ),
      );

      final data = response.data;
      if (data == null) {
        return false;
      }
      final newAccessToken = data['access_token'] as String?;
      final newRefreshToken = data['refresh_token'] as String?;

      if (newAccessToken == null) {
        return false;
      }

      await _secureStorage.saveAccessToken(newAccessToken);
      if (newRefreshToken != null) {
        await _secureStorage.saveRefreshToken(newRefreshToken);
      }

      _logger.info('Token refreshed successfully');
      return true;
    } catch (e) {
      _logger.error('Token refresh request failed', e);
      return false;
    }
  }
}
