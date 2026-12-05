/// Centralized route constants for Hungry Red.
/// Includes reserved route paths for upcoming modules.
class AppRoutes {
  AppRoutes._();

  // Active MVP routes
  static const String home = '/';
  static const String about = '/about';
  static const String contact = '/contact';

  // Future scalability route paths (Node.js + Express + MongoDB modules)
  static const String authLogin = '/auth/login';
  static const String restaurants = '/restaurants';
  static const String foodDetails = '/food/:id';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String payment = '/payment';
  static const String orderTracking = '/orders/:id/track';
  static const String profile = '/profile';
  static const String favorites = '/favorites';
  static const String orderHistory = '/orders';
  static const String restaurantAdmin = '/admin/restaurant';
  static const String deliveryPartner = '/partner/delivery';
}
