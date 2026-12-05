import '../shared/models/contact_message_model.dart';
import 'api_client.dart';

/// Result returned when submitting a Contact Us inquiry.
class ContactSubmissionResult {
  const ContactSubmissionResult({
    required this.success,
    required this.referenceId,
    required this.message,
  });

  final bool success;
  final String referenceId;
  final String message;
}

/// Service responsible for submitting Contact Us inquiries to the Next.js API.
class ContactService {
  const ContactService(this._apiClient);

  final ApiClient _apiClient;

  Future<ContactSubmissionResult> submitContactMessage(
    ContactMessageModel payload,
  ) async {
    final response = await _apiClient.post<Map<String, dynamic>>(
      '/contact',
      data: payload.toJson(),
    );
    final data = response.data;
    if (data != null && data['success'] == true) {
      return ContactSubmissionResult(
        success: true,
        referenceId: (data['referenceId'] ?? 'HR-NEW').toString(),
        message: (data['message'] ??
                'Thank you, ${payload.name}! Your inquiry has been received.')
            .toString(),
      );
    }

    throw const ApiException(
      message: 'Failed to submit contact inquiry to server.',
    );
  }
}
