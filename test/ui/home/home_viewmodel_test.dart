import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:base_mvvm_riverpod/ui/home/view_models/home_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../testing/fakes/fake_auth_repository.dart';
import '../../testing/fakes/fake_item_repository.dart';

void main() {
  group('HomeViewModel', () {
    test('loads items and computes completedCount', () async {
      final authRepo = FakeAuthRepository(isAuthenticated: true);
      final itemRepo = FakeItemRepository();
      final container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(authRepo),
          itemRepositoryProvider.overrideWithValue(itemRepo),
        ],
      );
      addTearDown(() {
        container.dispose();
        authRepo.dispose();
      });

      final state = await container.read(homeViewModelProvider.future);
      expect(state.items, hasLength(2));
      expect(state.completedCount, 1);
      expect(state.user?.email, 'test@example.com');
    });

    test('createItem, toggleItem, and deleteItem update state', () async {
      final authRepo = FakeAuthRepository(isAuthenticated: true);
      final itemRepo = FakeItemRepository();
      final container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(authRepo),
          itemRepositoryProvider.overrideWithValue(itemRepo),
        ],
      );
      addTearDown(() {
        container.dispose();
        authRepo.dispose();
      });

      await container.read(homeViewModelProvider.future);
      final notifier = container.read(homeViewModelProvider.notifier);

      await notifier.createItem(title: 'New Task', description: 'Details');
      expect(container.read(homeViewModelProvider).value?.items, hasLength(3));

      await notifier.toggleItem('1');
      expect(container.read(homeViewModelProvider).value?.completedCount, 2);

      await notifier.deleteItem('1');
      expect(container.read(homeViewModelProvider).value?.items, hasLength(2));
    });
  });
}
