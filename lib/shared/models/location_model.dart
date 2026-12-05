/// Represents a user delivery address option.
class LocationModel {
  const LocationModel({
    required this.id,
    required this.label,
    required this.address,
  });

  final String id;
  final String label;
  final String address;

  factory LocationModel.fromJson(Map<String, dynamic> json) {
    return LocationModel(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      label: (json['label'] ?? '').toString(),
      address: (json['address'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'address': address,
      };
}
