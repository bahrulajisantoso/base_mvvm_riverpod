import 'dart:async';

import 'package:base_mvvm_riverpod/data/repositories/auth/auth_repository.dart';
import 'package:base_mvvm_riverpod/domain/models/user/user.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({
    bool isAuthenticated = false,
    User? user,
    this.shouldFailLogin = false,
  }) : _isAuthenticated = isAuthenticated,
       _currentUser =
           user ??
           (isAuthenticated
               ? const User(id: 'u1', name: 'Tester', email: 'test@example.com')
               : null);

  final bool shouldFailLogin;
  final _controller = StreamController<bool>.broadcast();
  bool _isAuthenticated;
  User? _currentUser;

  @override
  bool get isAuthenticated => _isAuthenticated;

  @override
  User? get currentUser => _currentUser;

  @override
  Stream<bool> get authStateChanges => _controller.stream;

  @override
  Future<Result<void>> login({
    required String email,
    required String password,
  }) async {
    if (shouldFailLogin) {
      return Result.error(Exception('Invalid credentials'));
    }
    _isAuthenticated = true;
    _currentUser = User(id: 'u1', name: 'Tester', email: email);
    _controller.add(true);
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> logout() async {
    _isAuthenticated = false;
    _currentUser = null;
    _controller.add(false);
    return const Result.ok(null);
  }

  @override
  void dispose() {
    unawaited(_controller.close());
  }
}
