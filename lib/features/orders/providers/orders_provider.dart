import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/api_client.dart';
import '../../../services/service_providers.dart';
import '../../../shared/models/order_model.dart';

/// Immutable UI state for the customer Order History screen.
class OrdersState {
  const OrdersState({
    this.isLoading = false,
    this.orders = const [],
    this.errorMessage,
    this.activePhoneQuery,
  });

  final bool isLoading;
  final List<OrderModel> orders;
  final String? errorMessage;
  final String? activePhoneQuery;

  OrdersState copyWith({
    bool? isLoading,
    List<OrderModel>? orders,
    String? errorMessage,
    bool clearError = false,
    String? activePhoneQuery,
    bool clearPhoneQuery = false,
  }) {
    return OrdersState(
      isLoading: isLoading ?? this.isLoading,
      orders: orders ?? this.orders,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      activePhoneQuery: clearPhoneQuery
          ? null
          : (activePhoneQuery ?? this.activePhoneQuery),
    );
  }
}

/// Manages loading and refreshing the customer's placed order history
/// from the Next.js + Supabase backend.
class OrdersNotifier extends Notifier<OrdersState> {
  @override
  OrdersState build() {
    Future.microtask(loadOrders);
    return const OrdersState(isLoading: true);
  }

  Future<void> loadOrders() async {
    final storage = ref.read(storageServiceProvider);
    final savedIds = storage.getPlacedOrderIds();
    final phoneQuery = state.activePhoneQuery ?? storage.getLastCustomerPhone();

    if (savedIds.isEmpty && (phoneQuery == null || phoneQuery.isEmpty)) {
      state = state.copyWith(
        isLoading: false,
        orders: const [],
        clearError: true,
      );
      return;
    }

    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final orderService = ref.read(orderServiceProvider);
      final orders = savedIds.isNotEmpty && state.activePhoneQuery == null
          ? await orderService.fetchOrders(ids: savedIds)
          : await orderService.fetchOrders(phone: phoneQuery);
      state = state.copyWith(isLoading: false, orders: orders);
    } on ApiException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Could not load order history right now.',
      );
    }
  }

  Future<void> lookupByPhone(String phone) async {
    final trimmed = phone.trim();
    if (trimmed.isEmpty) {
      state = state.copyWith(clearPhoneQuery: true);
      await loadOrders();
      return;
    }

    state = state.copyWith(
      isLoading: true,
      clearError: true,
      activePhoneQuery: trimmed,
    );
    try {
      final storage = ref.read(storageServiceProvider);
      await storage.saveLastCustomerPhone(trimmed);
      final orderService = ref.read(orderServiceProvider);
      final orders = await orderService.fetchOrders(phone: trimmed);
      state = state.copyWith(isLoading: false, orders: orders);
    } on ApiException catch (e) {
      state = state.copyWith(isLoading: false, errorMessage: e.message);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Could not fetch orders for this phone number.',
      );
    }
  }

  void recordPlacedOrder(OrderModel order) {
    final updated = [
      order,
      ...state.orders.where((existing) => existing.id != order.id),
    ];
    state = state.copyWith(
      isLoading: false,
      orders: updated,
      clearError: true,
      clearPhoneQuery: true,
    );
  }
}

final ordersProvider = NotifierProvider<OrdersNotifier, OrdersState>(
  OrdersNotifier.new,
);
