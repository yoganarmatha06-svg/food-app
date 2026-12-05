import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/models/food_item_model.dart';
import '../../../shared/models/order_model.dart';
import '../../../shared/models/restaurant_model.dart';
import '../../../shared/widgets/category_card.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/food_item_card.dart';
import '../../../shared/widgets/promotional_banner.dart';
import '../../../shared/widgets/restaurant_card.dart';
import '../../../shared/widgets/section_title.dart';
import '../providers/home_provider.dart';
import '../widgets/cart_checkout_sheet.dart';
import '../widgets/home_header.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/horizontal_food_list_card.dart';
import '../widgets/location_picker_sheet.dart';
import '../widgets/profile_preview_sheet.dart';
import '../widgets/quick_promo_row.dart';
import '../widgets/todays_special_card.dart';

/// Redesigned Hungry Red Home Screen inspired by modern curated food apps.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openLocationPicker(HomeState state) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => LocationPickerSheet(
        locations: state.locations,
        selectedLocationId: state.selectedLocationId,
        onSelect: (location) {
          ref.read(homeProvider.notifier).selectLocation(location.id);
          AppSnackbar.showSuccess(
            context,
            'Delivery location set to ${location.address}',
          );
        },
      ),
    );
  }

  void _openProfilePreview(HomeState state) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => ProfilePreviewSheet(
        favoritesCount:
            state.favoriteRestaurantIds.length + state.favoriteDishIds.length,
      ),
    );
  }

  void _handleAddDish(FoodItemModel dish) {
    ref.read(homeProvider.notifier).addDishToCart(dish.id);
    AppSnackbar.showSuccess(
      context,
      '${dish.name} (₹${dish.price.toStringAsFixed(0)}) added!',
    );
  }

  void _openCartCheckout(HomeState state) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => CartCheckoutSheet(
        initialAddress: state.activeLocation.address,
        onOrderPlaced: _showOrderConfirmed,
      ),
    );
  }

  void _showOrderConfirmed(OrderModel order) {
    AppSnackbar.showSuccess(
      context,
      'Order ${order.id} placed! Status: ${order.status}',
    );
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: AppColors.success),
            SizedBox(width: 8),
            Text('Order Confirmed!'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Order ID: ${order.id}'),
            const SizedBox(height: 6),
            Text('Items: ${order.itemsSummary}'),
            const SizedBox(height: 6),
            Text('Total: ₹${order.totalAmount.toStringAsFixed(0)}'),
            const SizedBox(height: 6),
            Text('Payment: ${order.paymentMethod}'),
            const SizedBox(height: 6),
            Text('Delivering to: ${order.address}'),
            const SizedBox(height: 6),
            Text('Status: ${order.status}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);
    final horizontalPad = Responsive.horizontalPadding(context);

    final specialDish = homeState.todaysSpecial;
    final gridDishes = homeState.popularGridDishes;
    final listDishes = homeState.popularListDishes;

    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      bottomNavigationBar: homeState.totalCartItems > 0
          ? _FloatingCartBar(
              itemCount: homeState.totalCartItems,
              totalAmount: homeState.cartTotal,
              onTap: () => _openCartCheckout(homeState),
            )
          : null,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: notifier.loadCatalog,
          child: Responsive.centeredContainer(
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    horizontalPad,
                    AppConstants.spacingMd,
                    horizontalPad,
                    0,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HomeHeader(
                          location: homeState.activeLocation,
                          cartCount: homeState.totalCartItems,
                          onLocationTap: () => _openLocationPicker(homeState),
                          onProfileTap: () => _openProfilePreview(homeState),
                          onNotificationTap: () => AppSnackbar.showInfo(
                            context,
                            'No new order alerts right now.',
                          ),
                        ),
                        const SizedBox(height: AppConstants.spacingMd),
                        HomeSearchBar(
                          controller: _searchController,
                          query: homeState.searchQuery,
                          vegOnly: homeState.vegOnly,
                          onChanged: notifier.updateSearchQuery,
                          onClear: () {
                            _searchController.clear();
                            notifier.updateSearchQuery('');
                          },
                          onFilterTap: () {
                            notifier.toggleVegOnly();
                            AppSnackbar.showInfo(
                              context,
                              homeState.vegOnly
                                  ? 'Showing all dishes'
                                  : 'Pure Veg filter enabled',
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                if (homeState.isLoading && homeState.foodItems.isEmpty)
                  const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary),
                    ),
                  )
                else if (homeState.errorMessage != null &&
                    homeState.foodItems.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: _ErrorState(
                      message: homeState.errorMessage!,
                      onRetry: notifier.loadCatalog,
                    ),
                  )
                else ...[
                  // Hero Promotional Banner
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPad,
                      AppConstants.spacingLg,
                      horizontalPad,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: PromotionalBanner(
                        banners: homeState.banners,
                        onBannerTap: (banner) {
                          AppSnackbar.showSuccess(
                            context,
                            'Promo code ${banner.promoCode} applied!',
                          );
                        },
                      ),
                    ),
                  ),
                  // Side-by-side quick promo cards
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPad,
                      AppConstants.spacingMd,
                      horizontalPad,
                      0,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: QuickPromoRow(
                        onDiscountTap: () {
                          notifier.selectCategory('Desserts');
                          AppSnackbar.showInfo(
                            context,
                            'Filtered 20% Off Desserts!',
                          );
                        },
                        onFreeDeliveryTap: () => AppSnackbar.showInfo(
                          context,
                          'Free Delivery unlocked on orders above ₹299!',
                        ),
                      ),
                    ),
                  ),

                  // Food Categories
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPad,
                      AppConstants.spacingXl,
                      horizontalPad,
                      AppConstants.spacingMd,
                    ),
                    sliver: SliverToBoxAdapter(
                      child: SectionTitle(
                        title: 'Food Categories',
                        actionText: homeState.selectedCategory != null
                            ? 'Show all'
                            : 'See all',
                        onActionTap: () {
                          _searchController.clear();
                          notifier.clearFilters();
                        },
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SizedBox(
                      height: 98,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: horizontalPad),
                        itemCount: homeState.categories.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final category = homeState.categories[index];
                          return CategoryCard(
                            image: category.imageUrl,
                            title: category.title,
                            isSelected:
                                homeState.selectedCategory == category.title,
                            onTap: () =>
                                notifier.selectCategory(category.title),
                          );
                        },
                      ),
                    ),
                  ),

                  if (homeState.filteredDishes.isEmpty &&
                      homeState.filteredRestaurants.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(horizontalPad),
                        child: _EmptyFilterState(
                          onReset: () {
                            _searchController.clear();
                            notifier.clearFilters();
                          },
                        ),
                      ),
                    )
                  else ...[
                    // Today's Special
                    if (specialDish != null) ...[
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPad,
                          AppConstants.spacingLg,
                          horizontalPad,
                          AppConstants.spacingMd,
                        ),
                        sliver: const SliverToBoxAdapter(
                          child: SectionTitle(
                            title: "Today's Special",
                            trailing: _EndsInBadge(),
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding:
                            EdgeInsets.symmetric(horizontal: horizontalPad),
                        sliver: SliverToBoxAdapter(
                          child: TodaysSpecialCard(
                            dish: specialDish,
                            onAddTap: () => _handleAddDish(specialDish),
                            onTap: () => AppSnackbar.showInfo(
                              context,
                              '${specialDish.name} • ${specialDish.restaurantName}',
                            ),
                          ),
                        ),
                      ),
                    ],

                    // Popular Right Now (2-column cards + horizontal rows)
                    if (gridDishes.isNotEmpty || listDishes.isNotEmpty) ...[
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPad,
                          AppConstants.spacingXl,
                          horizontalPad,
                          AppConstants.spacingMd,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: SectionTitle(
                            title: 'Popular Right Now',
                            actionText: 'View all',
                            onActionTap: () {
                              _searchController.clear();
                              notifier.clearFilters();
                            },
                          ),
                        ),
                      ),
                      if (gridDishes.isNotEmpty)
                        SliverPadding(
                          padding:
                              EdgeInsets.symmetric(horizontal: horizontalPad),
                          sliver: SliverToBoxAdapter(
                            child: _PopularDishRowGrid(
                              dishes: gridDishes,
                              favoriteDishIds: homeState.favoriteDishIds,
                              onFavoriteToggle: notifier.toggleDishFavorite,
                              onAddTap: _handleAddDish,
                              onDishTap: (dish) => AppSnackbar.showInfo(
                                context,
                                '${dish.name} • ${dish.restaurantName}',
                              ),
                            ),
                          ),
                        ),
                      if (listDishes.isNotEmpty)
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            horizontalPad,
                            AppConstants.spacingMd,
                            horizontalPad,
                            0,
                          ),
                          sliver: SliverList.separated(
                            itemCount: listDishes.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final dish = listDishes[index];
                              return HorizontalFoodListCard(
                                dish: dish,
                                isFavorite: homeState.favoriteDishIds
                                    .contains(dish.id),
                                onFavoriteToggle: () =>
                                    notifier.toggleDishFavorite(dish.id),
                                onAddTap: () => _handleAddDish(dish),
                                onTap: () => AppSnackbar.showInfo(
                                  context,
                                  '${dish.name} • ${dish.restaurantName}',
                                ),
                              );
                            },
                          ),
                        ),
                    ],

                    // Popular Restaurants
                    if (homeState.filteredRestaurants.isNotEmpty) ...[
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPad,
                          AppConstants.spacingXl,
                          horizontalPad,
                          AppConstants.spacingMd,
                        ),
                        sliver: SliverToBoxAdapter(
                          child: SectionTitle(
                            title: 'Popular Restaurants',
                            subtitle:
                                '${homeState.filteredRestaurants.length} kitchens delivering fast',
                            icon: Icons.storefront_rounded,
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding:
                            EdgeInsets.symmetric(horizontal: horizontalPad),
                        sliver: _RestaurantGridOrList(
                          restaurants: homeState.filteredRestaurants,
                          favoriteIds: homeState.favoriteRestaurantIds,
                          onFavoriteToggle: notifier.toggleFavorite,
                          onRestaurantTap: _handleRestaurantSelection,
                        ),
                      ),
                    ],
                  ],

                  const SliverToBoxAdapter(
                    child: SizedBox(height: AppConstants.spacingXxl),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleRestaurantSelection(RestaurantModel restaurant) {
    AppSnackbar.showInfo(
      context,
      '${restaurant.name} • ${restaurant.deliveryTime}',
    );
  }
}

class _EndsInBadge extends StatelessWidget {
  const _EndsInBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.promoTint,
        borderRadius: BorderRadius.circular(999),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            size: 13,
            color: AppColors.coralAccent,
          ),
          SizedBox(width: 4),
          Text(
            'Ends in 04:20:11',
            style: TextStyle(
              color: AppColors.coralAccent,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _PopularDishRowGrid extends StatelessWidget {
  const _PopularDishRowGrid({
    required this.dishes,
    required this.favoriteDishIds,
    required this.onFavoriteToggle,
    required this.onAddTap,
    required this.onDishTap,
  });

  final List<FoodItemModel> dishes;
  final Set<String> favoriteDishIds;
  final ValueChanged<String> onFavoriteToggle;
  final ValueChanged<FoodItemModel> onAddTap;
  final ValueChanged<FoodItemModel> onDishTap;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: FoodItemCard(
              image: dishes[0].imageUrl,
              name: dishes[0].name,
              price: dishes[0].price,
              rating: dishes[0].rating,
              isVeg: dishes[0].isVeg,
              tag: dishes[0].badgeLabel,
              prepTime: dishes[0].prepTime,
              isFavorite: favoriteDishIds.contains(dishes[0].id),
              onFavoriteToggle: () => onFavoriteToggle(dishes[0].id),
              onAddTap: () => onAddTap(dishes[0]),
              onTap: () => onDishTap(dishes[0]),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: dishes.length > 1
                ? FoodItemCard(
                    image: dishes[1].imageUrl,
                    name: dishes[1].name,
                    price: dishes[1].price,
                    rating: dishes[1].rating,
                    isVeg: dishes[1].isVeg,
                    tag: dishes[1].badgeLabel,
                    prepTime: dishes[1].prepTime,
                    isFavorite: favoriteDishIds.contains(dishes[1].id),
                    onFavoriteToggle: () => onFavoriteToggle(dishes[1].id),
                    onAddTap: () => onAddTap(dishes[1]),
                    onTap: () => onDishTap(dishes[1]),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}

class _RestaurantGridOrList extends StatelessWidget {
  const _RestaurantGridOrList({
    required this.restaurants,
    required this.favoriteIds,
    required this.onFavoriteToggle,
    required this.onRestaurantTap,
  });

  final List<RestaurantModel> restaurants;
  final Set<String> favoriteIds;
  final ValueChanged<String> onFavoriteToggle;
  final ValueChanged<RestaurantModel> onRestaurantTap;

  @override
  Widget build(BuildContext context) {
    final columns = Responsive.gridColumns(context, mobile: 1);

    if (columns == 1) {
      return SliverList.separated(
        itemCount: restaurants.length,
        separatorBuilder: (_, _) => const SizedBox(height: 14),
        itemBuilder: (context, index) => _buildCard(restaurants[index]),
      );
    }

    return SliverGrid.builder(
      itemCount: restaurants.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        mainAxisExtent: 282,
      ),
      itemBuilder: (context, index) => _buildCard(restaurants[index]),
    );
  }

  Widget _buildCard(RestaurantModel restaurant) {
    return RestaurantCard(
      image: restaurant.imageUrl,
      name: restaurant.name,
      rating: restaurant.rating,
      deliveryTime: restaurant.deliveryTime,
      cuisine: restaurant.cuisine,
      deliveryInfo: restaurant.deliveryInfo,
      discountTag: restaurant.discountTag,
      distance: restaurant.distance,
      isPromoted: restaurant.isPromoted,
      isFavorite: favoriteIds.contains(restaurant.id),
      onFavoriteToggle: () => onFavoriteToggle(restaurant.id),
      onTap: () => onRestaurantTap(restaurant),
    );
  }
}

class _EmptyFilterState extends StatelessWidget {
  const _EmptyFilterState({required this.onReset});

  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.search_off_rounded,
            size: 46,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          Text(
            'No matching dishes or restaurants',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          Text(
            'Try clearing your filters or searching for another cuisine.',
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          CustomButton(
            title: 'Reset Filters',
            onPressed: onReset,
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 48,
            color: AppColors.primary,
          ),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          CustomButton(title: 'Retry', onPressed: onRetry),
        ],
      ),
    );
  }
}

class _FloatingCartBar extends StatelessWidget {
  const _FloatingCartBar({
    required this.itemCount,
    required this.totalAmount,
    required this.onTap,
  });

  final int itemCount;
  final double totalAmount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
        child: Material(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          elevation: 4,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              child: Row(
                children: [
                  const Icon(
                    Icons.shopping_bag_outlined,
                    color: AppColors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '$itemCount ${itemCount == 1 ? 'item' : 'items'} • ₹${totalAmount.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14.5,
                      ),
                    ),
                  ),
                  const Text(
                    'Checkout',
                    style: TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 14.5,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: AppColors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
