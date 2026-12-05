/// Represents a promotional offer banner in the home carousel.
class BannerModel {
  const BannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.promoCode,
    required this.imageUrl,
  });

  final String id;
  final String title;
  final String subtitle;
  final String badgeText;
  final String promoCode;
  final String imageUrl;

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      title: (json['title'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      badgeText: (json['badgeText'] ?? '').toString(),
      promoCode: (json['promoCode'] ?? '').toString(),
      imageUrl: (json['imageUrl'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'badgeText': badgeText,
        'promoCode': promoCode,
        'imageUrl': imageUrl,
      };
}
