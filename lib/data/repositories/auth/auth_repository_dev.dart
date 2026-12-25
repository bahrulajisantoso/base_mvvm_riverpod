import 'dart:async';

import 'package:base_mvvm_riverpod/data/repositories/auth/auth_repository.dart';
import 'package:base_mvvm_riverpod/domain/models/user/user.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:logging/logging.dart';

/// Development implementation of [AuthRepository] that authenticates locally
/// without hitting a remote server.
class AuthRepositoryDev implements AuthRepository {
  AuthRepositoryDev({bool initialAuthenticated = false})
    : _isAuthenticated = initialAuthenticated,
      _currentUser = initialAuthenticated ? _demoUser : null;

  static const _demoUser = User(
    id: 'dev-user-1',
    name: 'Developer',
    email: 'dev@example.com',
  );

  final _log = Logger('AuthRepositoryDev');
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
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (email.trim().isEmpty || password.trim().isEmpty) {
      return Result.error(Exception('Email and password cannot be empty.'));
    }

    _isAuthenticated = true;
    _currentUser = User(
      id: 'dev-user-1',
      name: email.split('@').first,
      email: email.trim(),
    );
    _controller.add(true);
    _log.info('User logged in (dev): ${_currentUser?.email}');
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> logout() async {
    _isAuthenticated = false;
    _currentUser = null;
    _controller.add(false);
    _log.info('User logged out (dev)');
    return const Result.ok(null);
  }

  @override
  void dispose() {
    unawaited(_controller.close());
  }
}
