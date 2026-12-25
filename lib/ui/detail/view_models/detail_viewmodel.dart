import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/domain/use_cases/toggle_item_use_case.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'detail_viewmodel.g.dart';

/// Family ViewModel demonstrating Riverpod Generator's parameterized
/// `autoDispose` async notifier (`detailViewModelProvider(id)`).
@riverpod
class DetailViewModel extends _$DetailViewModel {
  @override
  Future<Item> build(String id) async {
    final result = await ref.watch(itemRepositoryProvider).getItemById(id);
    return switch (result) {
      Ok<Item>(:final value) => value,
      Error<Item>(:final error) => throw error,
    };
  }

  Future<Result<Item>> toggle() async {
    final result = await ref.read(toggleItemUseCaseProvider).call(id);

    if (!ref.mounted) return result;

    if (result case Ok<Item>(:final value)) {
      state = AsyncData(value);
    }
    return result;
  }
}
