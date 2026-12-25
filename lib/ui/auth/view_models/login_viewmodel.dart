import 'package:base_mvvm_riverpod/data/repositories/repository_providers.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_viewmodel.g.dart';

/// ViewModel for the Login screen, generated with `riverpod_generator`.
@riverpod
class LoginViewModel extends _$LoginViewModel {
  @override
  FutureOr<void> build() {}

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    final result = await ref
        .read(authRepositoryProvider)
        .login(email: email, password: password);

    if (!ref.mounted) return;

    state = switch (result) {
      Ok<void>() => const AsyncData(null),
      Error<void>(:final error) => AsyncError(error, StackTrace.current),
    };
  }
}
