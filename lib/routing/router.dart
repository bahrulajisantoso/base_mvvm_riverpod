import 'dart:async';

import 'package:base_mvvm_riverpod/data/repositories/auth/auth_repository.dart';
import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:base_mvvm_riverpod/routing/routes.dart';
import 'package:base_mvvm_riverpod/ui/auth/widgets/login_screen.dart';
import 'package:base_mvvm_riverpod/ui/detail/widgets/detail_screen.dart';
import 'package:base_mvvm_riverpod/ui/home/widgets/home_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

/// Bridges [AuthRepository.authStateChanges] to [Listenable] for [GoRouter].
class _AuthRefreshNotifier extends ChangeNotifier {
  _AuthRefreshNotifier(Stream<bool> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<bool> _subscription;

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}

/// Top-level [GoRouter] configured with an auth redirect guard.
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  final authRepository = ref.watch(authRepositoryProvider);
  final refreshNotifier = _AuthRefreshNotifier(authRepository.authStateChanges);
  ref.onDispose(refreshNotifier.dispose);

  final router = GoRouter(
    initialLocation: Routes.home,
    debugLogDiagnostics: kDebugMode,
    refreshListenable: refreshNotifier,
    redirect: (context, state) {
      final isAuthenticated = authRepository.isAuthenticated;
      final isLoggingIn = state.matchedLocation == Routes.login;

      if (!isAuthenticated) {
        return isLoggingIn ? null : Routes.login;
      }
      if (isLoggingIn) {
        return Routes.home;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: Routes.home,
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: Routes.itemDetailRelative,
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return DetailScreen(itemId: id);
            },
          ),
        ],
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
}
