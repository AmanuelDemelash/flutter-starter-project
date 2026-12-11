/// Isolate Utilities
///
/// Helpers for running heavy computations off the main thread.
/// Prevents UI jank by moving expensive operations to isolates.
///
/// ## Usage:
/// ```dart
/// // Run heavy computation in isolate
/// final result = await IsolateUtils.compute(heavyJsonParse, jsonString);
///
/// // Parse large JSON
/// final data = await IsolateUtils.parseJson(largeJsonString);
///
/// // Encode to JSON
/// final jsonStr = await IsolateUtils.encodeJson(largeMap);
///
/// // Custom computation
/// final processed = await IsolateUtils.compute<List<int>, List<int>>(
///   (numbers) => numbers.map((n) => n * 2).toList(),
///   [1, 2, 3, 4, 5],
/// );
/// ```
///
/// ## When to Use:
/// - JSON parsing/encoding for large payloads (>100KB)
/// - Image processing
/// - Complex list operations
/// - File reading/writing
/// - Any computation taking >16ms (causes UI jank at 60fps)
///
/// ## When NOT to Use:
/// - Simple operations (overhead of isolate > benefit)
/// - Operations requiring UI context (can't pass widgets)
/// - Operations requiring platform channels directly
library;

import 'dart:convert';

import 'package:flutter/foundation.dart';

/// Utilities for running computations in isolates.
class IsolateUtils {
  IsolateUtils._();

  /// Run a computation in a separate isolate.
  ///
  /// [computation] must be a top-level or static function.
  /// [param] is passed to the computation.
  static Future<R> compute<P, R>(ComputeCallback<P, R> computation, P param) {
    return Flutter.compute(computation, param);
  }

  /// Parse JSON string in an isolate.
  ///
  /// Use for large JSON payloads (>100KB).
  static Future<dynamic> parseJson(String jsonString) {
    return compute(_parseJsonIsolate, jsonString);
  }

  /// Encode object to JSON string in an isolate.
  ///
  /// Use for large objects.
  static Future<String> encodeJson(Object object) {
    return compute(_encodeJsonIsolate, object);
  }

  /// Parse and decode JSON to specific type with mapper.
  ///
  /// Example:
  /// ```dart
  /// final users = await IsolateUtils.parseJsonAs<List<User>>(
  ///   jsonString,
  ///   (json) => (json as List).map((e) => User.fromJson(e)).toList(),
  /// );
  /// ```
  static Future<T> parseJsonAs<T>(
    String jsonString,
    T Function(dynamic json) mapper,
  ) async {
    final parsed = await parseJson(jsonString);
    // Mapping runs on main isolate since it may use non-sendable objects
    return mapper(parsed);
  }
}

// Top-level functions for isolate (must be top-level or static)

dynamic _parseJsonIsolate(String jsonString) {
  return jsonDecode(jsonString);
}

String _encodeJsonIsolate(Object object) {
  return jsonEncode(object);
}

/// Typedef for compute callback
typedef ComputeCallback<P, R> = FutureOr<R> Function(P param);

/// FutureOr type for flexibility
typedef FutureOr<T> = T;

/// Flutter compute wrapper (using foundation's compute)
class Flutter {
  Flutter._();

  static Future<R> compute<P, R>(
    ComputeCallback<P, R> callback,
    P param,
  ) async {
    // In debug mode on web, compute doesn't use isolates
    // We still call it for consistent behavior
    return foundationCompute(callback, param);
  }
}

/// Use foundation's compute directly
Future<R> foundationCompute<P, R>(ComputeCallback<P, R> callback, P param) {
  return compute(callback, param);
}
