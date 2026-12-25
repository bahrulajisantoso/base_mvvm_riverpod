import 'package:base_mvvm_riverpod/data/repositories/item/item_repository.dart';
import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'toggle_item_use_case.g.dart';

/// Example optional Domain Use Case.
///
/// Use cases are optional: introduce one only when business logic is complex
/// or shared across multiple ViewModels / Repositories.
class ToggleItemUseCase {
  const ToggleItemUseCase({required ItemRepository itemRepository})
    : _itemRepository = itemRepository;

  final ItemRepository _itemRepository;

  Future<Result<Item>> call(String itemId) {
    return _itemRepository.toggleItem(itemId);
  }
}

@riverpod
ToggleItemUseCase toggleItemUseCase(Ref ref) {
  return ToggleItemUseCase(
    itemRepository: ref.watch(itemRepositoryProvider),
  );
}
