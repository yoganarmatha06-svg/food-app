/// Represents a food dish item (special, popular, recommended, or trending).
class FoodItemModel {
  const FoodItemModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.category,
    required this.restaurantName,
    required this.description,
    this.originalPrice,
    this.reviewCountLabel,
    this.badgeLabel,
    this.isVeg = true,
    this.isTrending = false,
    this.isRecommended = false,
    this.isSpecial = false,
    this.prepTime = '20 min',
  });

  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final double? originalPrice;
  final double rating;
  final String? reviewCountLabel;
  final String? badgeLabel;
  final String category;
  final String restaurantName;
  final String description;
  final bool isVeg;
  final bool isTrending;
  final bool isRecommended;
  final bool isSpecial;
  final String prepTime;

  factory FoodItemModel.fromJson(Map<String, dynamic> json) {
    return FoodItemModel(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      imageUrl: (json['imageUrl'] ?? '').toString(),
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      originalPrice: (json['originalPrice'] as num?)?.toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCountLabel: json['reviewCountLabel']?.toString(),
      badgeLabel: json['badgeLabel']?.toString(),
      category: (json['category'] ?? '').toString(),
      restaurantName: (json['restaurantName'] ?? '').toString(),
      description: (json['description'] ?? '').toString(),
      isVeg: json['isVeg'] as bool? ?? true,
      isTrending: json['isTrending'] as bool? ?? false,
      isRecommended: json['isRecommended'] as bool? ?? false,
      isSpecial: json['isSpecial'] as bool? ?? false,
      prepTime: (json['prepTime'] ?? '20 min').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'imageUrl': imageUrl,
        'price': price,
        'originalPrice': originalPrice,
        'rating': rating,
        'reviewCountLabel': reviewCountLabel,
        'badgeLabel': badgeLabel,
        'category': category,
        'restaurantName': restaurantName,
        'description': description,
        'isVeg': isVeg,
        'isTrending': isTrending,
        'isRecommended': isRecommended,
        'isSpecial': isSpecial,
        'prepTime': prepTime,
      };
}
