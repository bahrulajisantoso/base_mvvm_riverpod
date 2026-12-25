import 'package:base_mvvm_riverpod/data/model/item/item_api_model.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

/// Local in-memory data source used in the development flavor, allowing the
/// app to run completely offline without a backend server.
class LocalDataService {
  final List<ItemApiModel> _items = [
    const ItemApiModel(
      id: '1',
      title: 'Explore MVVM Architecture',
      description:
          'Understand how Views, ViewModels, Repositories, and Services interact.',
      isCompleted: true,
    ),
    const ItemApiModel(
      id: '2',
      title: 'Use Riverpod Generator',
      description:
          'Annotate providers and notifiers with @riverpod for type-safe DI.',
      isCompleted: false,
    ),
    const ItemApiModel(
      id: '3',
      title: 'Run Unit & Widget Tests',
      description:
          'Verify ViewModels and Repositories using fakes and ProviderContainer.',
      isCompleted: false,
    ),
  ];

  int _nextId = 4;

  Future<Result<List<ItemApiModel>>> getItems() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return Result.ok(List<ItemApiModel>.unmodifiable(_items));
  }

  Future<Result<ItemApiModel>> getItemById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) {
      return Result.error(Exception('Item with id "$id" not found.'));
    }
    return Result.ok(_items[index]);
  }

  Future<Result<ItemApiModel>> createItem({
    required String title,
    required String description,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    final created = ItemApiModel(
      id: '${_nextId++}',
      title: title,
      description: description,
      isCompleted: false,
    );
    _items.insert(0, created);
    return Result.ok(created);
  }

  Future<Result<ItemApiModel>> toggleItem(String id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) {
      return Result.error(Exception('Item with id "$id" not found.'));
    }
    final current = _items[index];
    final updated = ItemApiModel(
      id: current.id,
      title: current.title,
      description: current.description,
      isCompleted: !current.isCompleted,
    );
    _items[index] = updated;
    return Result.ok(updated);
  }

  Future<Result<void>> deleteItem(String id) async {
    final removedCount = _items.length;
    _items.removeWhere((item) => item.id == id);
    if (_items.length == removedCount) {
      return Result.error(Exception('Item with id "$id" not found.'));
    }
    return const Result.ok(null);
  }
}
