import 'dart:async';

import 'package:base_mvvm_riverpod/data/repositories/auth/auth_repository.dart';
import 'package:base_mvvm_riverpod/data/services/api/api_client.dart';
import 'package:base_mvvm_riverpod/data/services/shared_preferences_service.dart';
import 'package:base_mvvm_riverpod/domain/models/user/user.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';
import 'package:logging/logging.dart';

/// Remote implementation of [AuthRepository] backed by [ApiClient] and
/// [SharedPreferencesService].
class AuthRepositoryRemote implements AuthRepository {
  AuthRepositoryRemote({
    required ApiClient apiClient,
    required SharedPreferencesService sharedPreferencesService,
  }) : _apiClient = apiClient,
       _sharedPreferencesService = sharedPreferencesService;

  final ApiClient _apiClient;
  final SharedPreferencesService _sharedPreferencesService;
  final _log = Logger('AuthRepositoryRemote');
  final _controller = StreamController<bool>.broadcast();

  bool _isAuthenticated = false;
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
    final result = await _apiClient.login(email: email, password: password);
    switch (result) {
      case Ok<String>(:final value):
        _apiClient.authToken = value;
        await _sharedPreferencesService.saveToken(value);
        _isAuthenticated = true;
        _currentUser = User(
          id: 'remote-user',
          name: email.split('@').first,
          email: email.trim(),
        );
        _controller.add(true);
        _log.info('User logged in (remote): ${_currentUser?.email}');
        return const Result.ok(null);
      case Error<String>(:final error):
        _log.warning('Login failed (remote)', error);
        return Result.error(error);
    }
  }

  @override
  Future<Result<void>> logout() async {
    await _sharedPreferencesService.saveToken(null);
    _apiClient.authToken = null;
    _isAuthenticated = false;
    _currentUser = null;
    _controller.add(false);
    _log.info('User logged out (remote)');
    return const Result.ok(null);
  }

  @override
  void dispose() {
    unawaited(_controller.close());
  }
}
