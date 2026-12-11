/// Sample Repository
///
/// Example of the repository pattern. The repository is the single source
/// of truth for data - it decides whether to fetch from API or cache.
///
/// This is intentionally kept simple. No forced clean architecture layers.
/// Just a practical pattern: Widget -> BLoC -> Repository -> API/Cache.
///
/// ## Usage:
/// ```dart
/// final repo = getIt<SampleRepository>();
///
/// // Get paginated items
/// final result = await repo.getItems(page: 1);
/// result.when(
///   success: (pagedData) => print('Got ${pagedData.items.length} items'),
///   failure: (error) => print('Error: $error'),
/// );
///
/// // Get single item
/// final item = await repo.getItemById('123');
/// ```
///
/// ## To copy this pattern for your feature:
/// 1. Copy this file to your feature folder
/// 2. Replace SampleItem with your model
/// 3. Update API endpoints and parsing
/// 4. Register in injection.dart
library;

import 'package:twof_starter_flutter/core/error/result.dart';
import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:twof_starter_flutter/core/network/api_response.dart';
import 'package:twof_starter_flutter/core/network/dio_client.dart';
import 'package:twof_starter_flutter/core/network/pagination.dart';
import 'package:twof_starter_flutter/core/storage/hive_service.dart';

/// A sample data model.
class SampleItem {
  factory SampleItem.fromJson(Map<String, dynamic> json) {
    return SampleItem(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      imageUrl: json['image_url'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'] as String)
          : null,
    );
  }
  const SampleItem({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    this.createdAt,
  });

  final String id;
  final String title;
  final String? description;
  final String? imageUrl;
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'image_url': imageUrl,
        'created_at': createdAt?.toIso8601String(),
      };
}

/// Repository for sample items.
///
/// Handles fetching from API with optional caching.
class SampleRepository {
  SampleRepository({
    required DioClient dioClient,
    required HiveService hiveService,
    AppLogger? logger,
  })  : _dio = dioClient,
        _cache = hiveService,
        _logger = logger ?? AppLogger();

  final DioClient _dio;
  final HiveService _cache;
  final AppLogger _logger;

  static const String _cacheKey = 'sample_items';
  static const String _endpoint = '/items';

  /// Fetch paginated list of items.
  Future<Result<PagedData<SampleItem>>> getItems({
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        _endpoint,
        queryParameters: {'page': page, 'per_page': perPage},
      );

      final apiResponse = ApiResponse<List<dynamic>>.fromJson(
        response.data ?? {},
        (json) => json as List<dynamic>,
      );

      if (!apiResponse.success) {
        return Result.failure(apiResponse.message ?? 'Failed to load items');
      }

      final items = (apiResponse.data ?? [])
          .map((e) => SampleItem.fromJson(e as Map<String, dynamic>))
          .toList();

      final hasMore = apiResponse.meta?.hasNextPage ?? items.length >= perPage;

      // Cache first page
      if (page == 1) {
        await _cache.put(
          _cacheKey,
          (apiResponse.data ?? []),
        );
      }

      return Result.success(PagedData<SampleItem>(
        items: items,
        hasMore: hasMore,
        total: apiResponse.meta?.total,
      ));
    } catch (e) {
      _logger.error('Failed to fetch items', e);

      // Try cache on first page
      if (page == 1) {
        final cached = _getCachedItems();
        if (cached != null) {
          return Result.success(PagedData<SampleItem>(
            items: cached,
            hasMore: false,
          ));
        }
      }

      return Result.failure(e.toString());
    }
  }

  /// Fetch a single item by ID.
  Future<Result<SampleItem>> getItemById(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_endpoint/$id',
      );

      final data = response.data;
      if (data == null) {
        return Result.failure('Item not found');
      }

      // If API wraps in { data: ... }
      final itemJson = data['data'] as Map<String, dynamic>? ?? data;
      return Result.success(SampleItem.fromJson(itemJson));
    } catch (e) {
      _logger.error('Failed to fetch item $id', e);
      return Result.failure(e.toString());
    }
  }

  /// Get cached items (for offline fallback).
  List<SampleItem>? _getCachedItems() {
    try {
      final cached = _cache.get<List<dynamic>>(_cacheKey);
      if (cached == null) return null;
      return cached
          .map((e) => SampleItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      _logger.error('Failed to read cache', e);
      return null;
    }
  }
}
