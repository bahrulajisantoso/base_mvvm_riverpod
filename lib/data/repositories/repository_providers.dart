import 'package:base_mvvm_riverpod/data/repositories/auth/auth_repository.dart';
import 'package:base_mvvm_riverpod/data/repositories/item/item_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'repository_providers.g.dart';

/// Seam for [AuthRepository]; overridden per flavor in `config/dependencies.dart`.
@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  throw UnimplementedError(
    'authRepositoryProvider must be overridden in ProviderScope.',
  );
}

/// Seam for [ItemRepository]; overridden per flavor in `config/dependencies.dart`.
@Riverpod(keepAlive: true)
ItemRepository itemRepository(Ref ref) {
  throw UnimplementedError(
    'itemRepositoryProvider must be overridden in ProviderScope.',
  );
}

/// Reactive authentication state stream exposed to routing and UI layers.
@Riverpod(keepAlive: true)
Stream<bool> authState(Ref ref) async* {
  final repository = ref.watch(authRepositoryProvider);
  yield repository.isAuthenticated;
  yield* repository.authStateChanges;
}
