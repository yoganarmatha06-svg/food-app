import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/service_providers.dart';
import '../../../shared/models/banner_model.dart';
import '../../../shared/models/category_model.dart';
import '../../../shared/models/food_item_model.dart';
import '../../../shared/models/location_model.dart';
import '../../../shared/models/order_model.dart';
import '../../../shared/models/restaurant_model.dart';
import '../../orders/providers/orders_provider.dart';

/// Represents a single dish line in the customer's cart.
class CartLineItem {
  const CartLineItem({required this.dish, required this.quantity});

  final FoodItemModel dish;
  final int quantity;

  double get lineTotal => dish.price * quantity;
}

/// Immutable UI state for the Home screen.
class HomeState {
  const HomeState({
    this.isLoading = true,
    this.errorMessage,
    this.banners = const [],
    this.categories = const [],
    this.restaurants = const [],
    this.foodItems = const [],
    this.locations = const [],
    this.selectedLocationId = 'loc_1',
    this.selectedCategory,
    this.searchQuery = '',
    this.vegOnly = false,
    this.favoriteRestaurantIds = const {},
    this.favoriteDishIds = const {},
    this.cartCounts = const {},
  });

  final bool isLoading;
  final String? errorMessage;
  final List<BannerModel> banners;
  final List<CategoryModel> categories;
  final List<RestaurantModel> restaurants;
  final List<FoodItemModel> foodItems;
  final List<LocationModel> locations;
  final String selectedLocationId;
  final String? selectedCategory;
  final String searchQuery;
  final bool vegOnly;
  final Set<String> favoriteRestaurantIds;
  final Set<String> favoriteDishIds;
  final Map<String, int> cartCounts;

  int get totalCartItems =>
      cartCounts.values.fold(0, (sum, count) => sum + count);

  List<CartLineItem> get cartItems {
    if (cartCounts.isEmpty) return const [];
    final dishById = {for (final item in foodItems) item.id: item};
    final lines = <CartLineItem>[];
    for (final entry in cartCounts.entries) {
      if (entry.value <= 0) continue;
      final dish = dishById[entry.key];
      if (dish != null) {
        lines.add(CartLineItem(dish: dish, quantity: entry.value));
      }
    }
    return lines;
  }

  double get cartTotal =>
      cartItems.fold(0.0, (sum, item) => sum + item.lineTotal);

  String get cartItemsSummary => cartItems
      .map((item) => '${item.quantity}x ${item.dish.name}')
      .join(', ');

  String get cartRestaurantName {
    final names = cartItems.map((e) => e.dish.restaurantName).toSet();
    if (names.isEmpty) return 'Hungry Red Kitchen';
    if (names.length == 1) return names.first;
    return '${names.first} + ${names.length - 1} more';
  }

  LocationModel get activeLocation {
    if (locations.isEmpty) {
      return const LocationModel(
        id: 'loc_1',
        label: 'Home',
        address: 'Select delivery location',
      );
    }
    return locations.firstWhere(
      (loc) => loc.id == selectedLocationId,
      orElse: () => locations.first,
    );
  }

  List<RestaurantModel> get filteredRestaurants {
    final query = searchQuery.trim().toLowerCase();
    return restaurants.where((restaurant) {
      final matchesCategory = selectedCategory == null ||
          restaurant.cuisine
              .toLowerCase()
              .contains(selectedCategory!.toLowerCase());
      final matchesQuery = query.isEmpty ||
          restaurant.name.toLowerCase().contains(query) ||
          restaurant.cuisine.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<FoodItemModel> get filteredDishes => _filterDishes(foodItems);

  FoodItemModel? get todaysSpecial {
    final specials = _filterDishes(
      foodItems.where((item) => item.isSpecial).toList(),
    );
    if (specials.isNotEmpty) return specials.first;
    final filtered = filteredDishes;
    return filtered.isNotEmpty ? filtered.first : null;
  }

  List<FoodItemModel> get popularGridDishes {
    final specialId = todaysSpecial?.id;
    return filteredDishes
        .where((item) => item.id != specialId)
        .take(2)
        .toList();
  }

  List<FoodItemModel> get popularListDishes {
    final specialId = todaysSpecial?.id;
    final gridIds = popularGridDishes.map((e) => e.id).toSet();
    return filteredDishes
        .where((item) => item.id != specialId && !gridIds.contains(item.id))
        .toList();
  }

  List<FoodItemModel> get recommendedDishes {
    return _filterDishes(
      foodItems.where((item) => item.isRecommended).toList(),
    );
  }

  List<FoodItemModel> get trendingDishes {
    return _filterDishes(
      foodItems.where((item) => item.isTrending).toList(),
    );
  }

  List<FoodItemModel> _filterDishes(List<FoodItemModel> source) {
    final query = searchQuery.trim().toLowerCase();
    return source.where((dish) {
      final matchesCategory = selectedCategory == null ||
          dish.category.toLowerCase() == selectedCategory!.toLowerCase();
      final matchesVeg = !vegOnly || dish.isVeg;
      final matchesQuery = query.isEmpty ||
          dish.name.toLowerCase().contains(query) ||
          dish.restaurantName.toLowerCase().contains(query) ||
          dish.category.toLowerCase().contains(query);
      return matchesCategory && matchesVeg && matchesQuery;
    }).toList();
  }

  HomeState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
    List<BannerModel>? banners,
    List<CategoryModel>? categories,
    List<RestaurantModel>? restaurants,
    List<FoodItemModel>? foodItems,
    List<LocationModel>? locations,
    String? selectedLocationId,
    String? selectedCategory,
    bool clearCategory = false,
    String? searchQuery,
    bool? vegOnly,
    Set<String>? favoriteRestaurantIds,
    Set<String>? favoriteDishIds,
    Map<String, int>? cartCounts,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      banners: banners ?? this.banners,
      categories: categories ?? this.categories,
      restaurants: restaurants ?? this.restaurants,
      foodItems: foodItems ?? this.foodItems,
      locations: locations ?? this.locations,
      selectedLocationId: selectedLocationId ?? this.selectedLocationId,
      selectedCategory:
          clearCategory ? null : (selectedCategory ?? this.selectedCategory),
      searchQuery: searchQuery ?? this.searchQuery,
      vegOnly: vegOnly ?? this.vegOnly,
      favoriteRestaurantIds:
          favoriteRestaurantIds ?? this.favoriteRestaurantIds,
      favoriteDishIds: favoriteDishIds ?? this.favoriteDishIds,
      cartCounts: cartCounts ?? this.cartCounts,
    );
  }
}

/// Manages Home screen catalog loading, filtering, location selection, and favorites.
class HomeNotifier extends Notifier<HomeState> {
  @override
  HomeState build() {
    final storage = ref.read(storageServiceProvider);
    final savedLocationId = storage.getSelectedLocationId() ?? 'loc_1';
    final savedFavorites = storage.getFavoriteRestaurantIds().toSet();

    Future.microtask(loadCatalog);

    return HomeState(
      selectedLocationId: savedLocationId,
      favoriteRestaurantIds: savedFavorites,
    );
  }

  Future<void> loadCatalog() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final foodService = ref.read(foodServiceProvider);
      final catalog = await foodService.fetchHomeCatalog();
      state = state.copyWith(
        isLoading: false,
        banners: catalog.banners,
        categories: catalog.categories,
        restaurants: catalog.restaurants,
        foodItems: catalog.foodItems,
        locations: catalog.locations,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Could not load restaurants right now. Please try again.',
      );
    }
  }

  void selectCategory(String title) {
    if (state.selectedCategory == title) {
      state = state.copyWith(clearCategory: true);
    } else {
      state = state.copyWith(selectedCategory: title);
    }
  }

  void toggleVegOnly() {
    state = state.copyWith(vegOnly: !state.vegOnly);
  }

  void clearFilters() {
    state = state.copyWith(
      clearCategory: true,
      searchQuery: '',
      vegOnly: false,
    );
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> selectLocation(String locationId) async {
    state = state.copyWith(selectedLocationId: locationId);
    final storage = ref.read(storageServiceProvider);
    await storage.saveSelectedLocationId(locationId);
  }

  Future<void> toggleFavorite(String restaurantId) async {
    final updated = Set<String>.from(state.favoriteRestaurantIds);
    if (updated.contains(restaurantId)) {
      updated.remove(restaurantId);
    } else {
      updated.add(restaurantId);
    }
    state = state.copyWith(favoriteRestaurantIds: updated);
    final storage = ref.read(storageServiceProvider);
    await storage.saveFavoriteRestaurantIds(updated.toList());
  }

  void toggleDishFavorite(String dishId) {
    final updated = Set<String>.from(state.favoriteDishIds);
    if (updated.contains(dishId)) {
      updated.remove(dishId);
    } else {
      updated.add(dishId);
    }
    state = state.copyWith(favoriteDishIds: updated);
  }

  void addDishToCart(String dishId) {
    final updated = Map<String, int>.from(state.cartCounts);
    updated[dishId] = (updated[dishId] ?? 0) + 1;
    state = state.copyWith(cartCounts: updated);
  }

  void decrementDishFromCart(String dishId) {
    final updated = Map<String, int>.from(state.cartCounts);
    final current = updated[dishId] ?? 0;
    if (current <= 1) {
      updated.remove(dishId);
    } else {
      updated[dishId] = current - 1;
    }
    state = state.copyWith(cartCounts: updated);
  }

  void clearCart() {
    state = state.copyWith(cartCounts: const {});
  }

  Future<OrderModel> submitOrder({
    required String customerName,
    required String customerPhone,
    required String address,
    String paymentMethod = 'COD',
  }) async {
    final itemsSummary = state.cartItemsSummary;
    if (itemsSummary.isEmpty) {
      throw StateError('Cart is empty.');
    }

    final orderService = ref.read(orderServiceProvider);
    final created = await orderService.placeOrder(
      customerName: customerName,
      customerPhone: customerPhone,
      address: address,
      restaurantName: state.cartRestaurantName,
      itemsSummary: itemsSummary,
      totalAmount: state.cartTotal,
      paymentMethod: paymentMethod,
    );
    final storage = ref.read(storageServiceProvider);
    await storage.addPlacedOrderId(created.id);
    await storage.saveLastCustomerPhone(customerPhone);
    ref.read(ordersProvider.notifier).recordPlacedOrder(created);
    clearCart();
    return created;
  }
}

final homeProvider = NotifierProvider<HomeNotifier, HomeState>(
  HomeNotifier.new,
);
