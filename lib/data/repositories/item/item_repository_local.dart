import 'package:base_mvvm_riverpod/data/model/item/item_api_model.dart';
import 'package:base_mvvm_riverpod/data/repositories/item/item_repository.dart';
import 'package:base_mvvm_riverpod/data/services/local/local_data_service.dart';
import 'package:base_mvvm_riverpod/domain/models/item/item.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

/// Local implementation of [ItemRepository] backed by [LocalDataService].
class ItemRepositoryLocal implements ItemRepository {
  ItemRepositoryLocal({required LocalDataService localDataService})
    : _localDataService = localDataService;

  final LocalDataService _localDataService;

  @override
  Future<Result<List<Item>>> getItems() async {
    final result = await _localDataService.getItems();
    return switch (result) {
      Ok<List<ItemApiModel>>(:final value) => Result.ok(
        value.map((dto) => dto.toDomain()).toList(growable: false),
      ),
      Error<List<ItemApiModel>>(:final error) => Result.error(error),
    };
  }

  @override
  Future<Result<Item>> getItemById(String id) async {
    final result = await _localDataService.getItemById(id);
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
    final result = await _localDataService.createItem(
      title: title,
      description: description,
    );
    return switch (result) {
      Ok<ItemApiModel>(:final value) => Result.ok(value.toDomain()),
      Error<ItemApiModel>(:final error) => Result.error(error),
    };
  }

  @override
  Future<Result<Item>> toggleItem(String id) async {
    final result = await _localDataService.toggleItem(id);
    return switch (result) {
      Ok<ItemApiModel>(:final value) => Result.ok(value.toDomain()),
      Error<ItemApiModel>(:final error) => Result.error(error),
    };
  }

  @override
  Future<Result<void>> deleteItem(String id) {
    return _localDataService.deleteItem(id);
  }
}
