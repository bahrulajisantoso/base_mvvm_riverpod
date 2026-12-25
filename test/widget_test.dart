import 'package:base_mvvm_riverpod/app.dart';
import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'testing/fakes/fake_auth_repository.dart';
import 'testing/fakes/fake_item_repository.dart';

void main() {
  testWidgets('redirects unauthenticated users to LoginScreen', (tester) async {
    final authRepo = FakeAuthRepository();
    final itemRepo = FakeItemRepository();
    addTearDown(authRepo.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(authRepo),
          itemRepositoryProvider.overrideWithValue(itemRepo),
        ],
        child: const MainApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Base MVVM + Riverpod'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('shows HomeScreen items when authenticated', (tester) async {
    final authRepo = FakeAuthRepository(isAuthenticated: true);
    final itemRepo = FakeItemRepository();
    addTearDown(authRepo.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(authRepo),
          itemRepositoryProvider.overrideWithValue(itemRepo),
        ],
        child: const MainApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('MVVM Base App'), findsOneWidget);
    expect(find.text('Item 1'), findsOneWidget);
    expect(find.text('Item 2'), findsOneWidget);
  });
}
