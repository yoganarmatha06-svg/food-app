/// Payload model for Contact Us inquiry submissions.
/// Ready to be serialized directly to a Node.js + Express + MongoDB API.
class ContactMessageModel {
  const ContactMessageModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.subject,
    required this.message,
  });

  final String name;
  final String email;
  final String phone;
  final String subject;
  final String message;

  factory ContactMessageModel.fromJson(Map<String, dynamic> json) {
    return ContactMessageModel(
      name: (json['name'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      phone: (json['phone'] ?? '').toString(),
      subject: (json['subject'] ?? '').toString(),
      message: (json['message'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'phone': phone,
        'subject': subject,
        'message': message,
        'createdAt': DateTime.now().toIso8601String(),
      };
}
