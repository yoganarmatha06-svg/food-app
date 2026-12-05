import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:first_flutter/app.dart';
import 'package:first_flutter/core/utils/validators.dart';
import 'package:first_flutter/services/api_client.dart';
import 'package:first_flutter/services/contact_service.dart';
import 'package:first_flutter/services/food_service.dart';
import 'package:first_flutter/services/order_service.dart';
import 'package:first_flutter/services/service_providers.dart';
import 'package:first_flutter/shared/models/banner_model.dart';
import 'package:first_flutter/shared/models/category_model.dart';
import 'package:first_flutter/shared/models/contact_message_model.dart';
import 'package:first_flutter/shared/models/food_item_model.dart';
import 'package:first_flutter/shared/models/location_model.dart';
import 'package:first_flutter/shared/models/order_model.dart';
import 'package:first_flutter/shared/models/restaurant_model.dart';
import 'package:first_flutter/shared/widgets/bottom_navigation.dart';
import 'package:first_flutter/shared/widgets/category_card.dart';
import 'package:first_flutter/shared/widgets/custom_app_bar.dart';
import 'package:first_flutter/shared/widgets/custom_button.dart';
import 'package:first_flutter/shared/widgets/custom_text_field.dart';
import 'package:first_flutter/shared/widgets/food_item_card.dart';
import 'package:first_flutter/shared/widgets/promotional_banner.dart';
import 'package:first_flutter/shared/widgets/restaurant_card.dart';
import 'package:first_flutter/shared/widgets/section_title.dart';

const _testBanners = [
  BannerModel(
    id: 'ban_1',
    title: 'Fresh & Delicious\nFood Delivered!',
    subtitle: 'On all biryanis & thalis',
    badgeText: 'FLAT 40% OFF • HUNGRY40',
    promoCode: 'HUNGRY40',
    imageUrl: 'https://example.com/banner.jpg',
  ),
];

const _testCategories = [
  CategoryModel(
    id: 'cat_south_indian',
    title: 'South Indian',
    imageUrl: 'https://example.com/south.jpg',
  ),
  CategoryModel(
    id: 'cat_biryani',
    title: 'Biryani',
    imageUrl: 'https://example.com/biryani.jpg',
  ),
];

const _testRestaurants = [
  RestaurantModel(
    id: 'rest_1',
    name: 'Test Kitchen',
    imageUrl: 'https://example.com/rest.jpg',
    rating: 4.8,
    reviewCount: 120,
    deliveryTime: '20 mins',
    cuisine: 'Biryani • South Indian',
    deliveryInfo: 'Free delivery',
    distance: '1.2 km',
  ),
];

const _testFoodItems = [
  FoodItemModel(
    id: 'food_1',
    name: 'Hyderabadi Dum Biryani',
    imageUrl: 'https://example.com/biryani_dish.jpg',
    price: 199,
    rating: 4.8,
    category: 'Biryani',
    restaurantName: 'Test Kitchen',
    description: 'Aromatic saffron rice',
    isSpecial: true,
    isRecommended: true,
    isTrending: true,
  ),
  FoodItemModel(
    id: 'food_2',
    name: 'Masala Dosa',
    imageUrl: 'https://example.com/dosa.jpg',
    price: 129,
    rating: 4.7,
    category: 'South Indian',
    restaurantName: 'Test Kitchen',
    description: 'Crispy dosa with sambar',
  ),
];

const _testLocations = [
  LocationModel(id: 'loc_1', label: 'Home', address: '12, MG Road, Bengaluru'),
];

class _FakeFoodService extends FoodService {
  _FakeFoodService() : super(ApiClient());

  @override
  Future<HomeCatalogData> fetchHomeCatalog() async {
    return const HomeCatalogData(
      banners: _testBanners,
      categories: _testCategories,
      restaurants: _testRestaurants,
      foodItems: _testFoodItems,
      locations: _testLocations,
    );
  }
}

class _FakeContactService extends ContactService {
  _FakeContactService() : super(ApiClient());

  @override
  Future<ContactSubmissionResult> submitContactMessage(
    ContactMessageModel payload,
  ) async {
    return ContactSubmissionResult(
      success: true,
      referenceId: 'HR-TEST1',
      message: 'Thank you, ${payload.name}! Your inquiry has been received.',
    );
  }
}

class _FakeOrderService extends OrderService {
  _FakeOrderService() : super(ApiClient());

  String? lastPaymentMethod;
  final List<OrderModel> _orders = [];

  @override
  Future<OrderModel> placeOrder({
    required String customerName,
    required String customerPhone,
    required String address,
    required String restaurantName,
    required String itemsSummary,
    required double totalAmount,
    String paymentMethod = 'COD',
  }) async {
    lastPaymentMethod = paymentMethod;
    final created = OrderModel(
      id: 'ORD-TEST1',
      customerName: customerName,
      customerPhone: customerPhone,
      address: address,
      restaurantName: restaurantName,
      itemsSummary: itemsSummary,
      totalAmount: totalAmount,
      paymentMethod: paymentMethod,
      status: 'Pending',
      createdAt: DateTime.now().toIso8601String(),
    );
    _orders.insert(0, created);
    return created;
  }

  @override
  Future<List<OrderModel>> fetchOrders({
    List<String>? ids,
    String? phone,
  }) async {
    return List<OrderModel>.from(_orders);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  group('Hungry Red App Navigation & Screens', () {
    late SharedPreferences prefs;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
    });

    testWidgets(
      'navigates smoothly between Home, About, and Contact via BottomNavigation',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              foodServiceProvider.overrideWithValue(_FakeFoodService()),
              contactServiceProvider.overrideWithValue(_FakeContactService()),
            ],
            child: const HungryRedApp(),
          ),
        );

        await tester.pump(const Duration(milliseconds: 250));
        await tester.pump();

        expect(find.text('Hungry Red'), findsWidgets);
        expect(find.text('Search for food or restaurants'), findsOneWidget);
        expect(find.text('Food Categories'), findsOneWidget);
        expect(find.text('South Indian'), findsOneWidget);
        expect(find.text('Biryani'), findsOneWidget);

        await tester.dragUntilVisible(
          find.text('Popular Right Now'),
          find.byType(CustomScrollView),
          const Offset(0, -200),
        );
        expect(find.text("Today's Special"), findsOneWidget);
        expect(find.text('Popular Right Now'), findsOneWidget);

        // Navigate to About page
        await tester.tap(find.text('About'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.text('About Us'), findsOneWidget);
        expect(find.text('Our Story'), findsOneWidget);
        expect(find.text('Our Mission'), findsOneWidget);
        expect(find.text('Our Vision'), findsOneWidget);
        expect(find.text('Why Choose Hungry Red?'), findsOneWidget);

        // Navigate to Contact page
        await tester.tap(find.text('Contact'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.text('Contact Us'), findsWidgets);
        expect(find.text('Send us a message'), findsOneWidget);
        expect(find.text('Submit Message'), findsOneWidget);

        // Validate empty Contact form submission
        await tester.dragUntilVisible(
          find.text('Submit Message'),
          find.byType(SingleChildScrollView).last,
          const Offset(0, -150),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Submit Message'));
        await tester.pump();

        expect(find.text('Please enter your name'), findsOneWidget);
        expect(find.text('Please enter your email address'), findsOneWidget);

        // Fill valid Contact form and submit
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Enter your full name'),
          'Aarav Sharma',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'you@example.com'),
          'aarav@example.com',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Enter 10-digit phone number'),
          '9876543210',
        );
        await tester.enterText(
          find.widgetWithText(
            TextFormField,
            'Order inquiry, restaurant partnership, or feedback',
          ),
          'Partnership Inquiry',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Write your message here...'),
          'We would love to list our kitchen on Hungry Red soon.',
        );
        await tester.pumpAndSettle();

        await tester.dragUntilVisible(
          find.text('Submit Message'),
          find.byType(SingleChildScrollView).last,
          const Offset(0, -150),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('Submit Message'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 800));

        expect(
          find.textContaining('Thank you, Aarav Sharma!'),
          findsOneWidget,
        );

        // Navigate back to Home
        await tester.tap(find.text('Home'));
        await tester.pump();
        expect(find.text('Popular Right Now'), findsOneWidget);
      },
    );

    testWidgets(
      'prompts Choose Payment Method with COD and Online Payment on Place Order',
      (tester) async {
        final fakeOrderService = _FakeOrderService();

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              sharedPreferencesProvider.overrideWithValue(prefs),
              foodServiceProvider.overrideWithValue(_FakeFoodService()),
              orderServiceProvider.overrideWithValue(fakeOrderService),
            ],
            child: const HungryRedApp(),
          ),
        );

        await tester.pump(const Duration(milliseconds: 250));
        await tester.pump();

        // Add Today's Special dish to cart
        await tester.dragUntilVisible(
          find.text("Today's Special"),
          find.byType(CustomScrollView),
          const Offset(0, -200),
        );
        await tester.dragUntilVisible(
          find.text('Add +'),
          find.byType(CustomScrollView),
          const Offset(0, -200),
        );
        await tester.drag(
          find.byType(CustomScrollView),
          const Offset(0, -120),
        );
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(find.text('Add +').first);
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('Checkout'), findsOneWidget);
        await tester.tap(find.text('Checkout'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));

        await tester.enterText(
          find.widgetWithText(TextFormField, 'Enter your full name'),
          'Kavin Raj',
        );
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Enter 10-digit phone number'),
          '9876543210',
        );
        await tester.pump();

        await tester.dragUntilVisible(
          find.byType(ElevatedButton).last,
          find.byType(SingleChildScrollView).last,
          const Offset(0, -150),
        );
        await tester.pump(const Duration(milliseconds: 200));
        await tester.tap(find.byType(ElevatedButton).last);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));

        expect(find.text('Choose Payment Method'), findsOneWidget);
        expect(find.text('COD (Cash on Delivery)'), findsOneWidget);
        expect(find.text('Online Payment'), findsOneWidget);

        await tester.tap(find.text('Online Payment'));
        await tester.pump();
        await tester.tap(find.text('Pay & Place Order'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));

        expect(fakeOrderService.lastPaymentMethod, equals('Online Payment'));
        expect(find.text('Order Confirmed!'), findsOneWidget);
        expect(find.text('Payment: Online Payment'), findsOneWidget);

        await tester.tap(find.text('OK'));
        await tester.pump(const Duration(milliseconds: 300));

        await tester.tap(find.text('Orders'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('My Orders'), findsOneWidget);
        expect(find.text('ORD-TEST1'), findsOneWidget);
        expect(find.text('Online Payment'), findsOneWidget);
      },
    );
  });

  group('Reusable Shared Widgets', () {
    testWidgets('renders all 9 required shared widgets with constructor params',
        (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            appBar: const CustomAppBar(
              title: 'Test Bar',
              showBrandBadge: true,
            ),
            bottomNavigationBar: BottomNavigation(
              currentIndex: 0,
              onTap: (_) {},
            ),
            body: SingleChildScrollView(
              child: Column(
                children: [
                  const SectionTitle(
                    title: 'Featured',
                    subtitle: 'Top picks',
                  ),
                  CustomButton(
                    title: 'Place Order',
                    onPressed: () => tapped = true,
                  ),
                  const CustomTextField(
                    label: 'Search',
                    hintText: 'Type here',
                  ),
                  const PromotionalBanner(
                    banners: _testBanners,
                    autoPlay: false,
                  ),
                  CategoryCard(
                    image: _testCategories.first.imageUrl,
                    title: 'Pizza',
                    isSelected: true,
                    onTap: () {},
                  ),
                  RestaurantCard(
                    image: _testRestaurants.first.imageUrl,
                    name: 'Test Kitchen',
                    rating: 4.8,
                    deliveryTime: '20 mins',
                    cuisine: 'Pizza • Italian',
                  ),
                  FoodItemCard(
                    image: _testFoodItems.first.imageUrl,
                    name: 'Margherita',
                    price: 199,
                    rating: 4.7,
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.text('Test Bar'), findsOneWidget);
      expect(find.text('Featured'), findsOneWidget);
      expect(find.text('Place Order'), findsOneWidget);
      expect(find.text('Pizza'), findsOneWidget);
      expect(find.text('Test Kitchen'), findsOneWidget);
      expect(find.text('Margherita'), findsOneWidget);
      expect(find.text('₹199'), findsOneWidget);

      await tester.tap(find.text('Place Order'));
      expect(tapped, isTrue);
    });
  });

  group('Validators', () {
    test('accepts only 10-digit phone numbers', () {
      expect(Validators.phone('9876543210'), isNull);
      expect(Validators.phone('987654321'), isNotNull);
      expect(Validators.phone('98765432101'), isNotNull);
      expect(Validators.phone('+91 98765 43210'), isNotNull);
      expect(Validators.phone(''), isNotNull);
    });
  });
}
