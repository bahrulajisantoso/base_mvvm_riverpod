import 'package:base_mvvm_riverpod/data/services/api/api_client.dart';
import 'package:base_mvvm_riverpod/data/services/local/local_data_service.dart';
import 'package:base_mvvm_riverpod/data/services/shared_preferences_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'service_providers.g.dart';

@Riverpod(keepAlive: true)
LocalDataService localDataService(Ref ref) => LocalDataService();

@Riverpod(keepAlive: true)
SharedPreferencesService sharedPreferencesService(Ref ref) =>
    SharedPreferencesService();

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) {
  throw UnimplementedError(
    'apiClientProvider must be overridden in ProviderScope for remote flavors.',
  );
}
