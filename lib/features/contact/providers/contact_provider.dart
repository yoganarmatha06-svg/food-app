import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/service_providers.dart';
import '../../../shared/models/contact_message_model.dart';

/// Immutable state for the Contact Us form submission lifecycle.
class ContactState {
  const ContactState({
    this.isSubmitting = false,
    this.successMessage,
    this.referenceId,
    this.errorMessage,
  });

  final bool isSubmitting;
  final String? successMessage;
  final String? referenceId;
  final String? errorMessage;

  ContactState copyWith({
    bool? isSubmitting,
    String? successMessage,
    String? referenceId,
    String? errorMessage,
    bool clearFeedback = false,
  }) {
    return ContactState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      successMessage:
          clearFeedback ? null : (successMessage ?? this.successMessage),
      referenceId: clearFeedback ? null : (referenceId ?? this.referenceId),
      errorMessage: clearFeedback ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// Manages Contact Us inquiry submission via [ContactService].
class ContactNotifier extends Notifier<ContactState> {
  @override
  ContactState build() => const ContactState();

  Future<bool> submitInquiry(ContactMessageModel payload) async {
    state = state.copyWith(isSubmitting: true, clearFeedback: true);
    try {
      final contactService = ref.read(contactServiceProvider);
      final result = await contactService.submitContactMessage(payload);
      state = state.copyWith(
        isSubmitting: false,
        successMessage: result.message,
        referenceId: result.referenceId,
      );
      return result.success;
    } catch (_) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Unable to send your message right now. Please try again.',
      );
      return false;
    }
  }

  void clearStatus() {
    state = state.copyWith(clearFeedback: true);
  }
}

final contactProvider = NotifierProvider<ContactNotifier, ContactState>(
  ContactNotifier.new,
);
