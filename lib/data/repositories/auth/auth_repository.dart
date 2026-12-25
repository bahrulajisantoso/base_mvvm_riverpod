import 'package:base_mvvm_riverpod/domain/models/user/user.dart';
import 'package:base_mvvm_riverpod/utils/result.dart';

/// Contract for authentication state and operations, with separate
/// development and remote implementations injected via Riverpod.
abstract interface class AuthRepository {
  /// Whether a user is currently authenticated.
  bool get isAuthenticated;

  /// The currently signed-in user, or `null` if signed out.
  User? get currentUser;

  /// Broadcast stream that emits whenever authentication status changes.
  Stream<bool> get authStateChanges;

  /// Attempts to authenticate with [email] and [password].
  Future<Result<void>> login({
    required String email,
    required String password,
  });

  /// Signs out the current user and clears persisted credentials.
  Future<Result<void>> logout();

  /// Releases resources owned by this repository.
  void dispose();
}
