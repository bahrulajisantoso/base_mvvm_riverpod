import 'package:base_mvvm_riverpod/utils/result.dart';

/// Simple key-value persistence wrapper for auth tokens and preferences.
///
/// Backed by in-memory storage in this base template so it works out of the box
/// without platform setup; swap in `shared_preferences` or
/// `flutter_secure_storage` when ready.
class SharedPreferencesService {
  String? _token;

  Future<Result<String?>> fetchToken() async {
    return Result.ok(_token);
  }

  Future<Result<void>> saveToken(String? token) async {
    _token = token;
    return const Result.ok(null);
  }
}
