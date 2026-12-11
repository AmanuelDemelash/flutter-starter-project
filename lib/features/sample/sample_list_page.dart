/// Sample List Page
///
/// Complete example of a paginated list screen using BLoC + Repository.
/// Shows: loading, error, empty, data, pagination, and pull-to-refresh.
///
/// ## Usage:
/// ```dart
/// // Add route in router.dart
/// GoRoute(
///   path: '/sample',
///   builder: (context, state) => BlocProvider(
///     create: (_) => getIt<SampleCubit>()..loadItems(),
///     child: const SampleListPage(),
///   ),
/// ),
/// ```
///
/// ## To copy this pattern:
/// 1. Copy this file to your feature folder
/// 2. Replace SampleItem/SampleCubit with your types
/// 3. Add route in router.dart
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:twof_starter_flutter/core/network/pagination.dart';
import 'package:twof_starter_flutter/features/sample/sample_cubit.dart';
import 'package:twof_starter_flutter/features/sample/sample_repository.dart';
import 'package:twof_starter_flutter/shared/widgets/error_view.dart';
import 'package:twof_starter_flutter/shared/widgets/loading_overlay.dart';

/// Paginated list page with all common states handled.
class SampleListPage extends StatelessWidget {
  const SampleListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sample List')),
      body: BlocBuilder<SampleCubit, PaginatedState<SampleItem>>(
        builder: (context, state) {
          // First load
          if (state.isFirstLoad) {
            return const Center(child: LoadingIndicator());
          }

          // Error on empty list
          if (state.status == PaginatedStatus.error && state.items.isEmpty) {
            return ErrorView(
              message: state.errorMessage ?? 'Failed to load data',
              onRetry: () => context.read<SampleCubit>().loadItems(),
            );
          }

          // Empty state
          if (state.status == PaginatedStatus.loaded && state.items.isEmpty) {
            return const EmptyView(
              title: 'No items yet',
              subtitle: 'Items will appear here once created',
            );
          }

          // Data list
          return RefreshIndicator(
            onRefresh: () => context.read<SampleCubit>().refresh(),
            child: NotificationListener<ScrollNotification>(
              onNotification: (scroll) {
                // Load more when near bottom
                if (scroll.metrics.pixels >=
                    scroll.metrics.maxScrollExtent - 200) {
                  context.read<SampleCubit>().loadItems();
                }
                return false;
              },
              child: ListView.builder(
                itemCount: state.items.length + (state.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  // Loading indicator at bottom
                  if (index == state.items.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: LoadingIndicator()),
                    );
                  }

                  final item = state.items[index];
                  return _SampleItemTile(item: item);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SampleItemTile extends StatelessWidget {
  const _SampleItemTile({required this.item});

  final SampleItem item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        child: Text(item.title.isNotEmpty ? item.title[0].toUpperCase() : '?'),
      ),
      title: Text(item.title),
      subtitle: item.description != null ? Text(item.description!) : null,
      onTap: () {
        // Navigate to detail
        // context.push('/sample/${item.id}');
      },
    );
  }
}
