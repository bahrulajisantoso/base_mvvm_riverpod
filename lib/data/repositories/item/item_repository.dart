import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

/// Single source of truth for [Item] domain models.
abstract interface class ItemRepository {
  Future<Result<List<Item>>> getItems();

  Future<Result<Item>> getItemById(String id);

  Future<Result<Item>> createItem({
    required String title,
    required String description,
  });

  Future<Result<Item>> toggleItem(String id);

  Future<Result<void>> deleteItem(String id);
}
