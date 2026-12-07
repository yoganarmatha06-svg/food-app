import 'package:flutter/foundation.dart';

/// Application-wide constants, spacing tokens, and Next.js API configuration.
class AppConstants {
  AppConstants._();

  static const String appName = 'Hungry Red';
  static const String appTagline = 'Cravings delivered fresh & fast';
  static const String appVersion = '1.0.0';

  static const String productionApiBaseUrl =
      'https://food-app-rho-ashen.vercel.app/api/v1';

  /// Unified Next.js API base URL shared by Flutter & React Admin.
  /// Override at build/run time via `--dart-define=API_BASE_URL=...`.
  static String get apiBaseUrl {
    const envUrl = String.fromEnvironment('API_BASE_URL');
    if (envUrl.isNotEmpty) return envUrl;
    if (kReleaseMode) return productionApiBaseUrl;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:3000/api/v1';
    }
    return 'http://localhost:3000/api/v1';
  }

  static const Duration apiConnectTimeout = Duration(seconds: 10);
  static const Duration apiReceiveTimeout = Duration(seconds: 15);

  // SharedPreferences keys
  static const String prefSelectedLocation = 'selected_delivery_location';
  static const String prefFavoriteRestaurantIds = 'favorite_restaurant_ids';
  static const String prefRecentSearches = 'recent_searches';
  static const String prefPlacedOrderIds = 'placed_order_ids';
  static const String prefLastCustomerPhone = 'last_customer_phone';

  // Layout & Spacing tokens
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 12.0;
  static const double spacingLg = 16.0;
  static const double spacingXl = 24.0;
  static const double spacingXxl = 32.0;

  static const double radiusSm = 8.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;

  static const double maxContentWidth = 1100.0;

  // Contact details
  static const String supportEmail = 'support@hungryred.com';
  static const String supportPhone = '+1 (800) 555-0199';
  static const String businessAddress =
      '420 Culinary Avenue, Suite 300, Downtown Food District, NY 10013';
}
