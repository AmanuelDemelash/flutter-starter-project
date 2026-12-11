/// Secure Storage Service
///
/// Encrypted storage for sensitive data like tokens and credentials.
/// Uses flutter_secure_storage under the hood.
///
/// ## Usage:
/// ```dart
/// final secureStorage = SecureStorageService();
///
/// // Save tokens
/// await secureStorage.saveAccessToken('jwt_token_here');
/// await secureStorage.saveRefreshToken('refresh_token_here');
///
/// // Read tokens
/// final accessToken = await secureStorage.readAccessToken();
/// final refreshToken = await secureStorage.readRefreshToken();
///
/// // Clear all secure data (e.g., on logout)
/// await secureStorage.clear();
///
/// // Save custom key-value pairs
/// await secureStorage.write('api_key', 'secret_key');
/// final apiKey = await secureStorage.read('api_key');
/// ```
library;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Service for secure encrypted storage of sensitive data.
class SecureStorageService {
  SecureStorageService({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  // Storage keys
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';

  // ─────────────────────────────────────────────────────────────────────────
  // Token Management
  // ─────────────────────────────────────────────────────────────────────────

  /// Save access token
  Future<void> saveAccessToken(String token) =>
      _storage.write(key: _accessTokenKey, value: token);

  /// Read access token
  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);

  /// Delete access token
  Future<void> deleteAccessToken() => _storage.delete(key: _accessTokenKey);

  /// Save refresh token
  Future<void> saveRefreshToken(String token) =>
      _storage.write(key: _refreshTokenKey, value: token);

  /// Read refresh token
  Future<String?> readRefreshToken() => _storage.read(key: _refreshTokenKey);

  /// Delete refresh token
  Future<void> deleteRefreshToken() => _storage.delete(key: _refreshTokenKey);

  /// Save both tokens at once
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait([
      saveAccessToken(accessToken),
      saveRefreshToken(refreshToken),
    ]);
  }

  /// Check if user is authenticated (has access token)
  Future<bool> hasAccessToken() async {
    final token = await readAccessToken();
    return token != null && token.isNotEmpty;
  }

  // ─────────────────────────────────────────────────────────────────────────
  // User ID
  // ─────────────────────────────────────────────────────────────────────────

  /// Save user ID
  Future<void> saveUserId(String userId) =>
      _storage.write(key: _userIdKey, value: userId);

  /// Read user ID
  Future<String?> readUserId() => _storage.read(key: _userIdKey);

  /// Delete user ID
  Future<void> deleteUserId() => _storage.delete(key: _userIdKey);

  // ─────────────────────────────────────────────────────────────────────────
  // Generic Read/Write
  // ─────────────────────────────────────────────────────────────────────────

  /// Write a value to secure storage
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  /// Read a value from secure storage
  Future<String?> read(String key) => _storage.read(key: key);

  /// Delete a value from secure storage
  Future<void> delete(String key) => _storage.delete(key: key);

  /// Check if a key exists
  Future<bool> containsKey(String key) => _storage.containsKey(key: key);

  // ─────────────────────────────────────────────────────────────────────────
  // Clear
  // ─────────────────────────────────────────────────────────────────────────

  /// Clear all tokens (useful for logout)
  Future<void> clearTokens() async {
    await Future.wait([
      deleteAccessToken(),
      deleteRefreshToken(),
    ]);
  }

  /// Clear all secure storage data
  Future<void> clear() => _storage.deleteAll();
}
