/// Sample Cubit
///
/// Example BLoC (Cubit) with pagination and all common states.
/// Shows the recommended pattern for list screens with:
/// - Initial load, loading more, refresh
/// - Error handling with retry
/// - Offline cache fallback
///
/// ## Usage:
/// ```dart
/// // Register in DI
/// getIt.registerFactory(() => SampleCubit(getIt<SampleRepository>()));
///
/// // Provide in widget tree
/// BlocProvider(
///   create: (_) => getIt<SampleCubit>()..loadItems(),
///   child: SampleListPage(),
/// )
///
/// // Listen to state
/// BlocBuilder<SampleCubit, PaginatedState<SampleItem>>(
///   builder: (context, state) {
///     if (state.isFirstLoad) return LoadingIndicator();
///     if (state.status == PaginatedStatus.error && state.items.isEmpty) {
///       return ErrorView(onRetry: () => context.read<SampleCubit>().loadItems());
///     }
///     return ListView.builder(...);
///   },
/// )
/// ```
///
/// ## To copy this pattern:
/// 1. Copy this file to your feature folder
/// 2. Replace SampleItem/SampleRepository with your types
/// 3. Register the new Cubit in injection.dart
library;

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:twof_starter_flutter/core/network/pagination.dart';
import 'package:twof_starter_flutter/features/sample/sample_repository.dart';

/// Cubit for managing a paginated list of SampleItems.
class SampleCubit extends Cubit<PaginatedState<SampleItem>> {
  SampleCubit(this._repository) : super(PaginatedState<SampleItem>.initial());

  final SampleRepository _repository;

  /// Load items (first page or next page).
  Future<void> loadItems() async {
    if (!state.canLoadMore) return;

    emit(state.copyWith(status: PaginatedStatus.loading));

    final result = await _repository.getItems(
      page: state.nextPage,
    );

    result.when(
      success: (pagedData) {
        emit(state.addPage(pagedData.items, pagedData.hasMore));
      },
      failure: (error) {
        emit(state.copyWith(
          status: PaginatedStatus.error,
          errorMessage: error,
        ));
      },
    );
  }

  /// Pull-to-refresh - resets state and loads first page.
  Future<void> refresh() async {
    emit(PaginatedState<SampleItem>.initial());
    await loadItems();
  }
}
