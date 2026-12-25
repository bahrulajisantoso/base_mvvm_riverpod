import 'package:base_mvvm_riverpod/data/model/item/item_api_model.dart';
import 'package:base_mvvm_riverpod/data/repositories/item/item_repository.dart';
import 'package:base_mvvm_riverpod/data/services/api/api_client.dart';
import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

/// Remote implementation of [ItemRepository] with in-memory caching.
class ItemRepositoryRemote implements ItemRepository {
  ItemRepositoryRemote({required ApiClient apiClient}) : _apiClient = apiClient;

  final ApiClient _apiClient;
  List<Item>? _cachedItems;

  @override
  Future<Result<List<Item>>> getItems() async {
    if (_cachedItems != null) {
      return Result.ok(List<Item>.unmodifiable(_cachedItems!));
    }

    final result = await _apiClient.getItems();
    return switch (result) {
      Ok<List<ItemApiModel>>(:final value) => () {
        final items = value
            .map((dto) => dto.toDomain())
            .toList(growable: false);
        _cachedItems = items;
        return Result.ok(items);
      }(),
      Error<List<ItemApiModel>>(:final error) => Result.error(error),
    };
  }

  @override
  Future<Result<Item>> getItemById(String id) async {
    final result = await _apiClient.getItemById(id);
    return switch (result) {
      Ok<ItemApiModel>(:final value) => Result.ok(value.toDomain()),
      Error<ItemApiModel>(:final error) => Result.error(error),
    };
  }

  @override
  Future<Result<Item>> createItem({
    required String title,
    required String description,
  }) async {
    final result = await _apiClient.createItem(
      title: title,
      description: description,
    );
    return switch (result) {
      Ok<ItemApiModel>(:final value) => () {
        final created = value.toDomain();
        _cachedItems = [created, ...?_cachedItems];
        return Result.ok(created);
      }(),
      Error<ItemApiModel>(:final error) => Result.error(error),
    };
  }

  @override
  Future<Result<Item>> toggleItem(String id) async {
    final current = _cachedItems?.where((item) => item.id == id).firstOrNull;
    if (current == null) {
      return Result.error(Exception('Item with id "$id" not found.'));
    }

    final result = await _apiClient.toggleItem(
      ItemApiModel.fromDomain(current),
    );
    return switch (result) {
      Ok<ItemApiModel>(:final value) => () {
        final updated = value.toDomain();
        _cachedItems = _cachedItems
            ?.map((item) => item.id == id ? updated : item)
            .toList(growable: false);
        return Result.ok(updated);
      }(),
      Error<ItemApiModel>(:final error) => Result.error(error),
    };
  }

  @override
  Future<Result<void>> deleteItem(String id) async {
    final result = await _apiClient.deleteItem(id);
    if (result.isOk) {
      _cachedItems = _cachedItems
          ?.where((item) => item.id != id)
          .toList(growable: false);
    }
    return result;
  }
}
