/// Hive Service
///
/// Local cache storage using Hive for fast key-value storage.
/// Good for caching API responses, user preferences, etc.
///
/// ## Usage:
/// ```dart
/// final hiveService = HiveService();
///
/// // Initialize (call once at app startup)
/// await hiveService.init();
///
/// // Store data
/// await hiveService.put('profile', {'name': 'John', 'email': 'john@example.com'});
/// await hiveService.put('settings', {'darkMode': true});
///
/// // Retrieve data
/// final profile = hiveService.get<Map>('profile');
/// final settings = hiveService.get<Map>('settings');
///
/// // Delete data
/// await hiveService.delete('profile');
///
/// // Clear all cached data
/// await hiveService.clear();
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file
/// 2. Remove `hive` and `hive_flutter` from pubspec.yaml
/// 3. Remove HiveService registration from injection.dart
/// 4. Remove Hive.initFlutter() from main.dart
library;

import 'package:hive_flutter/hive_flutter.dart';

/// Service for local cache storage using Hive.
class HiveService {
  static const String _defaultBoxName = 'app_cache';

  Box<dynamic>? _box;

  /// Whether the service has been initialized
  bool get isInitialized => _box != null && _box!.isOpen;

  /// Initialize Hive and open the default box.
  /// Call this once at app startup.
  Future<void> init({String boxName = _defaultBoxName}) async {
    if (_box != null && _box!.isOpen) return;

    await Hive.initFlutter();
    _box = await Hive.openBox<dynamic>(boxName);
  }

  /// Store a value with the given key.
  Future<void> put(String key, dynamic value) async {
    _ensureInitialized();
    await _box!.put(key, value);
  }

  /// Retrieve a value by key.
  T? get<T>(String key) {
    _ensureInitialized();
    return _box!.get(key) as T?;
  }

  /// Delete a value by key.
  Future<void> delete(String key) async {
    _ensureInitialized();
    await _box!.delete(key);
  }

  /// Check if a key exists.
  bool containsKey(String key) {
    _ensureInitialized();
    return _box!.containsKey(key);
  }

  /// Get all keys in the box.
  Iterable<dynamic> get keys {
    _ensureInitialized();
    return _box!.keys;
  }

  /// Get the number of entries.
  int get length {
    _ensureInitialized();
    return _box!.length;
  }

  /// Clear all data from the box.
  Future<void> clear() async {
    _ensureInitialized();
    await _box!.clear();
  }

  /// Close the box.
  Future<void> close() async {
    if (_box != null && _box!.isOpen) {
      await _box!.close();
    }
  }

  void _ensureInitialized() {
    if (_box == null || !_box!.isOpen) {
      throw StateError(
        'HiveService not initialized. Call init() first.',
      );
    }
  }
}
