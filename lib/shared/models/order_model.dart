/// Represents a customer order record stored in the backend Supabase database.
class OrderModel {
  const OrderModel({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.address,
    required this.restaurantName,
    required this.itemsSummary,
    required this.totalAmount,
    required this.paymentMethod,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String customerName;
  final String customerPhone;
  final String address;
  final String restaurantName;
  final String itemsSummary;
  final double totalAmount;
  final String paymentMethod;
  final String status;
  final String createdAt;

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: (json['id'] ?? '').toString(),
      customerName: (json['customerName'] ?? '').toString(),
      customerPhone: (json['customerPhone'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
      restaurantName: (json['restaurantName'] ?? '').toString(),
      itemsSummary: (json['itemsSummary'] ?? '').toString(),
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      paymentMethod: (json['paymentMethod'] ?? 'COD').toString(),
      status: (json['status'] ?? 'Pending').toString(),
      createdAt: (json['createdAt'] ?? '').toString(),
    );
  }
}
