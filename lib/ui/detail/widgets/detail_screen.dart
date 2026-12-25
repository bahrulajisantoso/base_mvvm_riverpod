import 'dart:async';

import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/ui/core/themes/dimens.dart';
import 'package:base_mvvm_riverpod/ui/core/ui/error_indicator.dart';
import 'package:base_mvvm_riverpod/ui/detail/view_models/detail_viewmodel.dart';
import 'package:base_mvvm_riverpod/ui/home/view_models/home_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Detail screen for a single [Item], loaded via family provider
/// `detailViewModelProvider(itemId)`.
class DetailScreen extends ConsumerWidget {
  const DetailScreen({
    required this.itemId,
    super.key,
  });

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailAsync = ref.watch(detailViewModelProvider(itemId));

    return Scaffold(
      appBar: AppBar(title: const Text('Item Detail')),
      body: switch (detailAsync) {
        AsyncLoading() => const Center(child: CircularProgressIndicator()),
        AsyncError(:final error) => ErrorIndicator(
          title: error.toString(),
          label: 'Retry',
          onPressed: () => ref.invalidate(detailViewModelProvider(itemId)),
        ),
        AsyncData(:final value) => _DetailBody(item: value),
      },
    );
  }
}

class _DetailBody extends ConsumerWidget {
  const _DetailBody({required this.item});

  final Item item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Padding(
      padding: Dimens.screenPadding(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  item.title,
                  style: theme.textTheme.headlineSmall,
                ),
              ),
              Chip(
                avatar: Icon(
                  item.isCompleted
                      ? Icons.check_circle_outline
                      : Icons.radio_button_unchecked,
                  size: 18,
                ),
                label: Text(item.isCompleted ? 'Completed' : 'Open'),
              ),
            ],
          ),
          const SizedBox(height: Dimens.paddingMedium),
          Text(
            item.description.isEmpty
                ? 'No description provided.'
                : item.description,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: Dimens.paddingLarge),
          FilledButton.icon(
            onPressed: () {
              unawaited(() async {
                await ref
                    .read(detailViewModelProvider(item.id).notifier)
                    .toggle();
                ref.invalidate(homeViewModelProvider);
              }());
            },
            icon: Icon(item.isCompleted ? Icons.undo : Icons.check),
            label: Text(
              item.isCompleted ? 'Mark as Open' : 'Mark as Completed',
            ),
          ),
        ],
      ),
    );
  }
}
