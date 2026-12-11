/// Preferences Service
///
/// Simple key-value storage using SharedPreferences.
/// Good for storing user preferences like theme, locale, onboarding status.
///
/// ## Usage:
/// ```dart
/// final prefs = PrefsService();
///
/// // Store preferences
/// await prefs.setString('locale', 'en');
/// await prefs.setBool('darkMode', true);
/// await prefs.setInt('lastSyncTimestamp', 1234567890);
///
/// // Retrieve preferences
/// final locale = await prefs.getString('locale');
/// final darkMode = await prefs.getBool('darkMode');
/// final timestamp = await prefs.getInt('lastSyncTimestamp');
///
/// // Remove a preference
/// await prefs.remove('locale');
///
/// // Clear all preferences
/// await prefs.clear();
/// ```
library;

import 'package:shared_preferences/shared_preferences.dart';

/// Service for simple key-value storage using SharedPreferences.
class PrefsService {
  SharedPreferences? _prefs;

  /// Get SharedPreferences instance (lazy initialization)
  Future<SharedPreferences> get _instance async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // ─────────────────────────────────────────────────────────────────────────
  // String
  // ─────────────────────────────────────────────────────────────────────────

  /// Set a string value
  Future<bool> setString(String key, String value) async {
    final prefs = await _instance;
    return prefs.setString(key, value);
  }

  /// Get a string value
  Future<String?> getString(String key) async {
    final prefs = await _instance;
    return prefs.getString(key);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Bool
  // ─────────────────────────────────────────────────────────────────────────

  /// Set a boolean value
  Future<bool> setBool(String key, bool value) async {
    final prefs = await _instance;
    return prefs.setBool(key, value);
  }

  /// Get a boolean value
  Future<bool?> getBool(String key) async {
    final prefs = await _instance;
    return prefs.getBool(key);
  }

  /// Get a boolean value with default
  Future<bool> getBoolOrDefault(String key, {bool defaultValue = false}) async {
    final prefs = await _instance;
    return prefs.getBool(key) ?? defaultValue;
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Int
  // ─────────────────────────────────────────────────────────────────────────

  /// Set an integer value
  Future<bool> setInt(String key, int value) async {
    final prefs = await _instance;
    return prefs.setInt(key, value);
  }

  /// Get an integer value
  Future<int?> getInt(String key) async {
    final prefs = await _instance;
    return prefs.getInt(key);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Double
  // ─────────────────────────────────────────────────────────────────────────

  /// Set a double value
  Future<bool> setDouble(String key, double value) async {
    final prefs = await _instance;
    return prefs.setDouble(key, value);
  }

  /// Get a double value
  Future<double?> getDouble(String key) async {
    final prefs = await _instance;
    return prefs.getDouble(key);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // String List
  // ─────────────────────────────────────────────────────────────────────────

  /// Set a string list
  Future<bool> setStringList(String key, List<String> value) async {
    final prefs = await _instance;
    return prefs.setStringList(key, value);
  }

  /// Get a string list
  Future<List<String>?> getStringList(String key) async {
    final prefs = await _instance;
    return prefs.getStringList(key);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Utility
  // ─────────────────────────────────────────────────────────────────────────

  /// Check if a key exists
  Future<bool> containsKey(String key) async {
    final prefs = await _instance;
    return prefs.containsKey(key);
  }

  /// Remove a key
  Future<bool> remove(String key) async {
    final prefs = await _instance;
    return prefs.remove(key);
  }

  /// Clear all preferences
  Future<bool> clear() async {
    final prefs = await _instance;
    return prefs.clear();
  }

  /// Get all keys
  Future<Set<String>> getKeys() async {
    final prefs = await _instance;
    return prefs.getKeys();
  }
}
