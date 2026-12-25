import 'package:base_mvvm_riverpod/data/model/item/item_api_model.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

/// Remote API client used in staging/production flavors.
///
/// Replace the stubbed methods with your HTTP client (`package:http` or `dio`)
/// while keeping the [Result]-based contract unchanged.
class ApiClient {
  ApiClient({required this.baseUrl});

  final String baseUrl;
  String? authToken;

  Future<Result<String>> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (email.isEmpty || password.isEmpty) {
      return Result.error(Exception('Email and password are required.'));
    }
    return const Result.ok('staging-jwt-token');
  }

  Future<Result<List<ItemApiModel>>> getItems() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return const Result.ok([
      ItemApiModel(
        id: 'remote-1',
        title: 'Staging Remote Item',
        description: 'Loaded via ApiClient targeting the staging environment.',
        isCompleted: false,
      ),
    ]);
  }

  Future<Result<ItemApiModel>> getItemById(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return Result.ok(
      ItemApiModel(
        id: id,
        title: 'Staging Remote Item #$id',
        description: 'Loaded from $baseUrl/items/$id',
        isCompleted: false,
      ),
    );
  }

  Future<Result<ItemApiModel>> createItem({
    required String title,
    required String description,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return Result.ok(
      ItemApiModel(
        id: 'remote-${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        description: description,
        isCompleted: false,
      ),
    );
  }

  Future<Result<ItemApiModel>> toggleItem(ItemApiModel item) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return Result.ok(
      ItemApiModel(
        id: item.id,
        title: item.title,
        description: item.description,
        isCompleted: !item.isCompleted,
      ),
    );
  }

  Future<Result<void>> deleteItem(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return const Result.ok(null);
  }
}
