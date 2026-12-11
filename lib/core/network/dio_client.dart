/// Dio Client
///
/// Centralized HTTP client with configured interceptors.
/// Handles authentication, error mapping, and logging.
///
/// ## Usage:
/// ```dart
/// final dioClient = DioClient(secureStorage);
///
/// // GET request
/// final response = await dioClient.get('/users/me');
/// final user = User.fromJson(response.data);
///
/// // POST request
/// final response = await dioClient.post('/auth/login', data: {
///   'email': 'user@example.com',
///   'password': 'password123',
/// });
///
/// // PUT request
/// await dioClient.put('/users/me', data: {'name': 'New Name'});
///
/// // DELETE request
/// await dioClient.delete('/posts/123');
///
/// // With query parameters
/// final response = await dioClient.get('/posts', queryParameters: {
///   'page': 1,
///   'limit': 20,
/// });
/// ```
library;

import 'package:dio/dio.dart';

import 'package:twof_starter_flutter/core/config/environment.dart';
import 'package:twof_starter_flutter/core/config/flavor_config.dart';
import 'package:twof_starter_flutter/core/constants/app_constants.dart';
import 'package:twof_starter_flutter/core/network/interceptors/auth_interceptor.dart';
import 'package:twof_starter_flutter/core/network/interceptors/error_interceptor.dart';
import 'package:twof_starter_flutter/core/network/interceptors/logging_interceptor.dart';
import 'package:twof_starter_flutter/core/network/interceptors/retry_interceptor.dart';
import 'package:twof_starter_flutter/core/storage/secure_storage_service.dart';

/// HTTP client wrapper with authentication and error handling.
class DioClient {
  DioClient(this._secureStorage) {
    _dio = Dio(_baseOptions);
    _setupInterceptors();
  }

  final SecureStorageService _secureStorage;
  late final Dio _dio;

  /// Get base URL from flavor config or environment
  static String get _baseUrl {
    final flavorUrl = FlavorConfig.values.baseUrl;
    if (flavorUrl.isNotEmpty) return flavorUrl;
    return Environment.baseUrl;
  }

  /// Default Dio options
  BaseOptions get _baseOptions => BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout:
            const Duration(milliseconds: AppConstants.connectTimeout),
        receiveTimeout:
            const Duration(milliseconds: AppConstants.receiveTimeout),
        sendTimeout: const Duration(milliseconds: AppConstants.defaultTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

  /// Setup interceptors
  void _setupInterceptors() {
    _dio.interceptors.addAll([
      AuthInterceptor(_secureStorage, _dio),
      ErrorInterceptor(),
      createRetryInterceptor(_dio),
      if (Environment.enableLogging) LoggingInterceptor(),
    ]);
  }

  /// Get underlying Dio instance (for advanced usage)
  Dio get dio => _dio;

  // ─────────────────────────────────────────────────────────────────────────
  // HTTP Methods
  // ─────────────────────────────────────────────────────────────────────────

  /// GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) =>
      _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );

  /// POST request
  Future<Response<T>> post<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) =>
      _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );

  /// PUT request
  Future<Response<T>> put<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) =>
      _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );

  /// PATCH request
  Future<Response<T>> patch<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) =>
      _dio.patch<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );

  /// DELETE request
  Future<Response<T>> delete<T>(
    String path, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) =>
      _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );

  /// Upload file with multipart form data
  Future<Response<T>> upload<T>(
    String path, {
    required FormData data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onSendProgress,
  }) =>
      _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
      );

  /// Download file
  Future<Response> download(
    String urlPath,
    String savePath, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    void Function(int, int)? onReceiveProgress,
  }) =>
      _dio.download(
        urlPath,
        savePath,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
}
