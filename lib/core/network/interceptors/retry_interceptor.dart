/// Retry Interceptor
///
/// Automatically retries failed requests on transient network errors.
/// Uses exponential backoff to avoid overwhelming the server.
///
/// ## Usage:
/// ```dart
/// // Added automatically by DioClient
/// // Retries up to 3 times on timeout/connection errors
///
/// // You can also configure it manually:
/// dio.interceptors.add(RetryInterceptor(
///   dio: dio,
///   retries: 3,
///   retryDelays: [1.seconds, 2.seconds, 4.seconds],
/// ));
/// ```
///
/// ## To Remove:
/// 1. Delete this file
/// 2. Remove `dio_smart_retry` from pubspec.yaml
/// 3. Remove from DioClient._setupInterceptors()
library;

import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

/// Creates a retry interceptor for Dio with sensible defaults.
///
/// Retries on connection timeouts, send timeouts, and network errors.
/// Does NOT retry on 4xx client errors (except 408, 429).
Interceptor createRetryInterceptor(Dio dio) {
  return RetryInterceptor(
    dio: dio,
    logPrint: print,
    retryDelays: const [
      Duration(seconds: 1),
      Duration(seconds: 2),
      Duration(seconds: 4),
    ],
    retryableExtraStatuses: {408, 429},
  );
}
