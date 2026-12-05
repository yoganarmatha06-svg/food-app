import '../shared/models/order_model.dart';
import 'api_client.dart';

/// Service responsible for submitting and fetching customer orders from
/// the Next.js backend backed by Supabase.
class OrderService {
  const OrderService(this._apiClient);

  final ApiClient _apiClient;

  /// Places a new order via `POST /orders` and returns the persisted [OrderModel].
  Future<OrderModel> placeOrder({
    required String customerName,
    required String customerPhone,
    required String address,
    required String restaurantName,
    required String itemsSummary,
    required double totalAmount,
    String paymentMethod = 'COD',
  }) async {
    final response = await _apiClient.post<Map<String, dynamic>>(
      '/orders',
      data: {
        'customerName': customerName.trim(),
        'customerPhone': customerPhone.trim(),
        'address': address.trim(),
        'restaurantName': restaurantName.trim(),
        'itemsSummary': itemsSummary.trim(),
        'totalAmount': totalAmount,
        'paymentMethod': paymentMethod,
      },
    );

    final rawOrder = response.data?['order'];
    if (rawOrder is Map<String, dynamic>) {
      return OrderModel.fromJson(rawOrder);
    }

    throw const ApiException(
      message: 'Unexpected response from order server.',
    );
  }

  /// Fetches customer orders from `GET /orders` filtered by [ids] or [phone].
  Future<List<OrderModel>> fetchOrders({
    List<String>? ids,
    String? phone,
  }) async {
    final queryParameters = <String, dynamic>{};
    if (ids != null && ids.isNotEmpty) {
      queryParameters['ids'] = ids.join(',');
    } else if (phone != null && phone.trim().isNotEmpty) {
      queryParameters['phone'] = phone.trim();
    }

    final response = await _apiClient.get<Map<String, dynamic>>(
      '/orders',
      queryParameters: queryParameters.isEmpty ? null : queryParameters,
    );

    final rawList = response.data?['orders'];
    if (rawList is! List) return const [];
    return rawList
        .whereType<Map<String, dynamic>>()
        .map(OrderModel.fromJson)
        .toList();
  }
}
