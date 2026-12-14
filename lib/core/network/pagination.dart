/// Pagination Helper
///
/// Generic pagination state and controller for infinite scroll lists.
/// Works with any API that returns paginated data.
///
/// ## Usage with BLoC:
/// ```dart
/// class UserListCubit extends Cubit<PaginatedState<User>> {
///   UserListCubit(this._repo) : super(PaginatedState.initial());
///
///   final UserRepository _repo;
///
///   Future<void> loadUsers() async {
///     if (!state.canLoadMore) return;
///     emit(state.copyWith(status: PaginatedStatus.loading));
///
///     final result = await _repo.getUsers(page: state.nextPage);
///     result.when(
///       success: (data) => emit(state.addPage(data.items, data.hasMore)),
///       failure: (error) => emit(state.copyWith(
///         status: PaginatedStatus.error,
///         errorMessage: error,
///       )),
///     );
///   }
///
///   Future<void> refresh() async {
///     emit(PaginatedState.initial());
///     await loadUsers();
///   }
/// }
/// ```
///
/// ## Usage in Widget:
/// ```dart
/// NotificationListener<ScrollNotification>(
///   onNotification: (scroll) {
///     if (scroll.metrics.pixels >= scroll.metrics.maxScrollExtent - 200) {
///       context.read<UserListCubit>().loadUsers();
///     }
///     return false;
///   },
///   child: ListView.builder(
///     itemCount: state.items.length + (state.hasMore ? 1 : 0),
///     itemBuilder: (context, index) {
///       if (index == state.items.length) return LoadingIndicator();
///       return UserTile(user: state.items[index]);
///     },
///   ),
/// )
/// ```
library;

import 'package:equatable/equatable.dart';

/// Status of a paginated request.
enum PaginatedStatus { initial, loading, loaded, error }

/// Generic paginated state that works with any data type.
class PaginatedState<T> extends Equatable {
  /// Initial empty state.
  factory PaginatedState.initial() {
    return const PaginatedState(items: [], status: PaginatedStatus.initial);
  }
  const PaginatedState({
    required this.items,
    required this.status,
    this.currentPage = 0,
    this.hasMore = true,
    this.errorMessage,
  });

  final List<T> items;
  final PaginatedStatus status;
  final int currentPage;
  final bool hasMore;
  final String? errorMessage;

  /// Next page to request.
  int get nextPage => currentPage + 1;

  /// Whether we can load more data.
  bool get canLoadMore => hasMore && status != PaginatedStatus.loading;

  /// Whether this is the first load.
  bool get isFirstLoad => status == PaginatedStatus.loading && items.isEmpty;

  /// Whether we're loading more (not first load).
  bool get isLoadingMore =>
      status == PaginatedStatus.loading && items.isNotEmpty;

  /// Add a new page of items.
  PaginatedState<T> addPage(List<T> newItems, bool moreAvailable) {
    return PaginatedState<T>(
      items: [...items, ...newItems],
      status: PaginatedStatus.loaded,
      currentPage: currentPage + 1,
      hasMore: moreAvailable,
    );
  }

  PaginatedState<T> copyWith({
    List<T>? items,
    PaginatedStatus? status,
    int? currentPage,
    bool? hasMore,
    String? errorMessage,
  }) {
    return PaginatedState<T>(
      items: items ?? this.items,
      status: status ?? this.status,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        items,
        status,
        currentPage,
        hasMore,
        errorMessage,
      ];
}

/// A page of data returned from the API.
class PagedData<T> {
  const PagedData({required this.items, required this.hasMore, this.total});

  final List<T> items;
  final bool hasMore;
  final int? total;
}
