import 'dart:async';

import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/routing/routes.dart';
import 'package:base_mvvm_riverpod/ui/core/themes/dimens.dart';
import 'package:base_mvvm_riverpod/ui/core/ui/error_indicator.dart';
import 'package:base_mvvm_riverpod/ui/home/view_models/home_viewmodel.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Home screen displaying the list of [Item]s managed by [homeViewModelProvider].
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _showCreateItemDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

    final created = await showDialog<({String title, String description})>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('New Item'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: Dimens.paddingMedium),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 2,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final title = titleController.text.trim();
                if (title.isEmpty) return;
                Navigator.of(dialogContext).pop((
                  title: title,
                  description: descriptionController.text.trim(),
                ));
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );

    titleController.dispose();
    descriptionController.dispose();

    if (created == null || !context.mounted) return;

    final result = await ref
        .read(homeViewModelProvider.notifier)
        .createItem(
          title: created.title,
          description: created.description,
        );

    if (!context.mounted) return;
    if (result case Error<Item>(:final error)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeAsync = ref.watch(homeViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MVVM Base App'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () => unawaited(
              ref.read(homeViewModelProvider.notifier).logout(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => unawaited(_showCreateItemDialog(context, ref)),
        icon: const Icon(Icons.add),
        label: const Text('Add Item'),
      ),
      body: switch (homeAsync) {
        AsyncLoading() => const Center(child: CircularProgressIndicator()),
        AsyncError(:final error) => ErrorIndicator(
          title: error.toString(),
          label: 'Retry',
          onPressed: () => ref.invalidate(homeViewModelProvider),
        ),
        AsyncData(:final value) => _HomeContent(state: value),
      },
    );
  }
}

class _HomeContent extends ConsumerWidget {
  const _HomeContent({required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final items = state.items;

    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(Dimens.paddingLarge),
          child: Text(
            'No items yet. Tap "Add Item" to create one.',
            style: theme.textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => ref.read(homeViewModelProvider.notifier).refresh(),
      child: ListView.separated(
        padding: Dimens.screenPadding(context),
        itemCount: items.length + 1,
        separatorBuilder: (_, _) => const SizedBox(height: Dimens.paddingSmall),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _HomeHeader(state: state);
          }
          final item = items[index - 1];
          return _ItemCard(item: item);
        },
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final userName = state.user?.name ?? 'Guest';
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: Dimens.paddingSmall),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Hello, $userName', style: theme.textTheme.titleLarge),
          Chip(
            label: Text('${state.completedCount}/${state.items.length} done'),
          ),
        ],
      ),
    );
  }
}

class _ItemCard extends ConsumerWidget {
  const _ItemCard({required this.item});

  final Item item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: ListTile(
        leading: Checkbox(
          value: item.isCompleted,
          onChanged: (_) => unawaited(
            ref.read(homeViewModelProvider.notifier).toggleItem(item.id),
          ),
        ),
        title: Text(
          item.title,
          style: TextStyle(
            decoration: item.isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: item.description.isEmpty
            ? null
            : Text(
                item.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
        trailing: IconButton(
          tooltip: 'Delete item',
          icon: const Icon(Icons.delete_outline),
          onPressed: () => unawaited(
            ref.read(homeViewModelProvider.notifier).deleteItem(item.id),
          ),
        ),
        onTap: () => context.go(Routes.itemDetailWithId(item.id)),
      ),
    );
  }
}
