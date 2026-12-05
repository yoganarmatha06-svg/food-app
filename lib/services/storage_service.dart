import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

/// Local key-value persistence service backed by SharedPreferences.
class StorageService {
  const StorageService(this._prefs);

  final SharedPreferences _prefs;

  String? getSelectedLocationId() {
    return _prefs.getString(AppConstants.prefSelectedLocation);
  }

  Future<bool> saveSelectedLocationId(String locationId) {
    return _prefs.setString(AppConstants.prefSelectedLocation, locationId);
  }

  List<String> getFavoriteRestaurantIds() {
    return _prefs.getStringList(AppConstants.prefFavoriteRestaurantIds) ??
        const [];
  }

  Future<bool> saveFavoriteRestaurantIds(List<String> ids) {
    return _prefs.setStringList(AppConstants.prefFavoriteRestaurantIds, ids);
  }

  List<String> getRecentSearches() {
    return _prefs.getStringList(AppConstants.prefRecentSearches) ?? const [];
  }

  Future<bool> saveRecentSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return false;
    final existing = List<String>.from(getRecentSearches())
      ..remove(trimmed)
      ..insert(0, trimmed);
    final limited = existing.take(6).toList();
    return _prefs.setStringList(AppConstants.prefRecentSearches, limited);
  }

  List<String> getPlacedOrderIds() {
    return _prefs.getStringList(AppConstants.prefPlacedOrderIds) ?? const [];
  }

  Future<bool> addPlacedOrderId(String orderId) async {
    final trimmed = orderId.trim();
    if (trimmed.isEmpty) return false;
    final existing = List<String>.from(getPlacedOrderIds())
      ..remove(trimmed)
      ..insert(0, trimmed);
    return _prefs.setStringList(
      AppConstants.prefPlacedOrderIds,
      existing.take(30).toList(),
    );
  }

  String? getLastCustomerPhone() {
    return _prefs.getString(AppConstants.prefLastCustomerPhone);
  }

  Future<bool> saveLastCustomerPhone(String phone) {
    return _prefs.setString(AppConstants.prefLastCustomerPhone, phone.trim());
  }
}
