import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_client.dart';
import 'contact_service.dart';
import 'food_service.dart';
import 'order_service.dart';
import 'storage_service.dart';

/// Overridden at app startup in `main.dart` with the initialized instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope.',
  );
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

final storageServiceProvider = Provider<StorageService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return StorageService(prefs);
});

final foodServiceProvider = Provider<FoodService>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return FoodService(apiClient);
});

final contactServiceProvider = Provider<ContactService>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return ContactService(apiClient);
});

final orderServiceProvider = Provider<OrderService>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return OrderService(apiClient);
});
