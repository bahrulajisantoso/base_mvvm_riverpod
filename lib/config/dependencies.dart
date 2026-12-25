import 'package:base_mvvm_riverpod/data/repositories/auth/auth_repository_dev.dart';
import 'package:base_mvvm_riverpod/data/repositories/auth/auth_repository_remote.dart';
import 'package:base_mvvm_riverpod/data/repositories/item/item_repository_local.dart';
import 'package:base_mvvm_riverpod/data/repositories/item/item_repository_remote.dart';
import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:base_mvvm_riverpod/data/services/api/api_client.dart';
import 'package:base_mvvm_riverpod/data/services/service_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// Riverpod provider overrides for the local development flavor.
List<Override> get developmentOverrides => [
  authRepositoryProvider.overrideWith((ref) {
    final repository = AuthRepositoryDev();
    ref.onDispose(repository.dispose);
    return repository;
  }),
  itemRepositoryProvider.overrideWith((ref) {
    return ItemRepositoryLocal(
      localDataService: ref.watch(localDataServiceProvider),
    );
  }),
];

/// Riverpod provider overrides for the remote staging flavor.
List<Override> get stagingOverrides => [
  apiClientProvider.overrideWithValue(
    ApiClient(baseUrl: 'https://staging.api.example.com'),
  ),
  authRepositoryProvider.overrideWith((ref) {
    final repository = AuthRepositoryRemote(
      apiClient: ref.watch(apiClientProvider),
      sharedPreferencesService: ref.watch(sharedPreferencesServiceProvider),
    );
    ref.onDispose(repository.dispose);
    return repository;
  }),
  itemRepositoryProvider.overrideWith((ref) {
    return ItemRepositoryRemote(
      apiClient: ref.watch(apiClientProvider),
    );
  }),
];
