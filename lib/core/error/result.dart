/// Result Type
///
/// A simple Result type for operations that can succeed or fail.
/// Alternative to Either from dartz for simpler use cases.
///
/// ## Usage:
/// ```dart
/// // Creating results
/// Result<User> success = Result.success(user);
/// Result<User> failure = Result.failure('User not found');
///
/// // Pattern matching
/// result.when(
///   success: (user) => print('Got user: ${user.name}'),
///   failure: (error) => print('Error: $error'),
/// );
///
/// // Checking state
/// if (result.isSuccess) {
///   final user = result.data!;
/// }
///
/// // Mapping
/// final nameResult = result.map((user) => user.name);
/// ```
library;

/// Result type for operations that can succeed or fail.
class Result<T> {
  const Result._({
    this.data,
    this.error,
    required this.isSuccess,
  });

  /// Creates a success result with data.
  factory Result.success(T data) => Result._(
        data: data,
        isSuccess: true,
      );

  /// Creates a failure result with error message.
  factory Result.failure(String error) => Result._(
        error: error,
        isSuccess: false,
      );

  /// The success data (null if failure).
  final T? data;

  /// The error message (null if success).
  final String? error;

  /// Whether the result is a success.
  final bool isSuccess;

  /// Whether the result is a failure.
  bool get isFailure => !isSuccess;

  /// Pattern match on the result.
  R when<R>({
    required R Function(T data) success,
    required R Function(String error) failure,
  }) {
    if (isSuccess && data != null) {
      return success(data as T);
    }
    return failure(error ?? 'Unknown error');
  }

  /// Map the success data to a new type.
  Result<R> map<R>(R Function(T data) mapper) {
    if (isSuccess && data != null) {
      return Result.success(mapper(data as T));
    }
    return Result.failure(error ?? 'Unknown error');
  }

  /// FlatMap the success data to a new Result.
  Result<R> flatMap<R>(Result<R> Function(T data) mapper) {
    if (isSuccess && data != null) {
      return mapper(data as T);
    }
    return Result.failure(error ?? 'Unknown error');
  }

  /// Get data or a default value.
  T getOrElse(T defaultValue) => data ?? defaultValue;

  /// Get data or throw an exception.
  T getOrThrow() {
    if (isSuccess && data != null) {
      return data as T;
    }
    throw Exception(error ?? 'Unknown error');
  }

  @override
  String toString() =>
      isSuccess ? 'Result.success($data)' : 'Result.failure($error)';
}
