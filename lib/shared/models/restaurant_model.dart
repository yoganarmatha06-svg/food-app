/// Represents a restaurant listing on Hungry Red.
class RestaurantModel {
  const RestaurantModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.deliveryTime,
    required this.cuisine,
    required this.deliveryInfo,
    this.discountTag,
    this.distance = '1.8 km',
    this.isPromoted = false,
  });

  final String id;
  final String name;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final String deliveryTime;
  final String cuisine;
  final String deliveryInfo;
  final String? discountTag;
  final String distance;
  final bool isPromoted;

  factory RestaurantModel.fromJson(Map<String, dynamic> json) {
    return RestaurantModel(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      imageUrl: (json['imageUrl'] ?? '').toString(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      deliveryTime: (json['deliveryTime'] ?? '').toString(),
      cuisine: (json['cuisine'] ?? '').toString(),
      deliveryInfo: (json['deliveryInfo'] ?? '').toString(),
      discountTag: json['discountTag']?.toString(),
      distance: (json['distance'] ?? '1.8 km').toString(),
      isPromoted: json['isPromoted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'imageUrl': imageUrl,
        'rating': rating,
        'reviewCount': reviewCount,
        'deliveryTime': deliveryTime,
        'cuisine': cuisine,
        'deliveryInfo': deliveryInfo,
        'discountTag': discountTag,
        'distance': distance,
        'isPromoted': isPromoted,
      };
}
