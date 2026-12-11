/// Base API Response Model
///
/// Generic wrapper for standard API responses. Adapts to your server's
/// response format. Most APIs return: { data, message, status/success }.
///
/// ## Usage:
/// ```dart
/// final response = await dioClient.get('/users');
/// final apiResponse = ApiResponse<List<dynamic>>.fromJson(
///   response.data,
///   (json) => json as List<dynamic>,
/// );
///
/// if (apiResponse.success) {
///   final users = apiResponse.data;
/// } else {
///   showError(apiResponse.message);
/// }
/// ```
///
/// ## With typed models:
/// ```dart
/// final apiResponse = ApiResponse<User>.fromJson(
///   response.data,
///   (json) => User.fromJson(json as Map<String, dynamic>),
/// );
/// ```
library;

/// Generic API response wrapper.
///
/// Customize the field names in [fromJson] to match your server's format.
class ApiResponse<T> {
  /// Convenience for error responses.
  factory ApiResponse.error(String message, {int? statusCode}) {
    return ApiResponse<T>(
      success: false,
      message: message,
      statusCode: statusCode,
    );
  }

  /// Convenience for responses that are just the data (no wrapper).
  factory ApiResponse.data(T data) {
    return ApiResponse<T>(data: data);
  }

  /// Parse from JSON map.
  ///
  /// [fromJsonT] converts the `data` field to type [T].
  /// Adjust the field names ('data', 'message', 'success') to your API format.
  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic json) fromJsonT,
  ) {
    return ApiResponse<T>(
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['message'] as String?,
      success: json['success'] as bool? ?? json['status'] == 'success',
      statusCode: json['status_code'] as int?,
      meta: json['meta'] != null
          ? ResponseMeta.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }
  const ApiResponse({
    this.data,
    this.message,
    this.success = true,
    this.statusCode,
    this.meta,
  });

  final T? data;
  final String? message;
  final bool success;
  final int? statusCode;
  final ResponseMeta? meta;

  bool get hasData => data != null;
  bool get hasError => !success;
}

/// Pagination metadata from API response.
class ResponseMeta {
  factory ResponseMeta.fromJson(Map<String, dynamic> json) {
    return ResponseMeta(
      currentPage: json['current_page'] as int? ?? 1,
      lastPage: json['last_page'] as int? ?? 1,
      perPage: json['per_page'] as int? ?? 20,
      total: json['total'] as int? ?? 0,
    );
  }
  const ResponseMeta({
    this.currentPage = 1,
    this.lastPage = 1,
    this.perPage = 20,
    this.total = 0,
  });

  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  bool get hasNextPage => currentPage < lastPage;
  int get nextPage => currentPage + 1;
}
