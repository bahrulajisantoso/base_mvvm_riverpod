import 'package:base_mvvm_riverpod/data/repositories/item/item_repository.dart';
import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

class FakeItemRepository implements ItemRepository {
  FakeItemRepository({
    List<Item>? initialItems,
    this.shouldFail = false,
  }) : _items = List<Item>.of(initialItems ?? _defaultItems);

  static const _defaultItems = [
    Item(
      id: '1',
      title: 'Item 1',
      description: 'First sample item',
      isCompleted: false,
    ),
    Item(
      id: '2',
      title: 'Item 2',
      description: 'Second sample item',
      isCompleted: true,
    ),
  ];

  final bool shouldFail;
  final List<Item> _items;
  int _nextId = 100;

  @override
  Future<Result<List<Item>>> getItems() async {
    if (shouldFail) {
      return Result.error(Exception('Failed to load items'));
    }
    return Result.ok(List<Item>.unmodifiable(_items));
  }

  @override
  Future<Result<Item>> getItemById(String id) async {
    if (shouldFail) {
      return Result.error(Exception('Failed to load item'));
    }
    final match = _items.where((item) => item.id == id).firstOrNull;
    if (match == null) {
      return Result.error(Exception('Item $id not found'));
    }
    return Result.ok(match);
  }

  @override
  Future<Result<Item>> createItem({
    required String title,
    required String description,
  }) async {
    if (shouldFail) {
      return Result.error(Exception('Failed to create item'));
    }
    final created = Item(
      id: '${_nextId++}',
      title: title,
      description: description,
      isCompleted: false,
    );
    _items.insert(0, created);
    return Result.ok(created);
  }

  @override
  Future<Result<Item>> toggleItem(String id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) {
      return Result.error(Exception('Item $id not found'));
    }
    final updated = _items[index].copyWith(
      isCompleted: !_items[index].isCompleted,
    );
    _items[index] = updated;
    return Result.ok(updated);
  }

  @override
  Future<Result<void>> deleteItem(String id) async {
    _items.removeWhere((item) => item.id == id);
    return const Result.ok(null);
  }
}
