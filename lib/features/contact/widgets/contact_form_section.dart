import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/models/contact_message_model.dart';
import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../providers/contact_provider.dart';

/// Validated Contact Us form card supporting frontend submission and future API POST.
class ContactFormSection extends ConsumerStatefulWidget {
  const ContactFormSection({super.key});

  @override
  ConsumerState<ContactFormSection> createState() => _ContactFormSectionState();
}

class _ContactFormSectionState extends ConsumerState<ContactFormSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    final payload = ContactMessageModel(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      subject: _subjectController.text.trim(),
      message: _messageController.text.trim(),
    );

    final success =
        await ref.read(contactProvider.notifier).submitInquiry(payload);

    if (!mounted) return;

    if (success) {
      _formKey.currentState?.reset();
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _subjectController.clear();
      _messageController.clear();
      AppSnackbar.showSuccess(
        context,
        'Message sent successfully! We will get back to you soon.',
      );
    } else {
      AppSnackbar.showError(
        context,
        'Something went wrong while sending your message.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final contactState = ref.watch(contactProvider);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: AppColors.cardShadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send us a message',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Fill out the form below and our support team will reply within 24 hours.',
              style: textTheme.bodyMedium?.copyWith(fontSize: 13),
            ),
            if (contactState.successMessage != null) ...[
              const SizedBox(height: 16),
              _SuccessBanner(
                message: contactState.successMessage!,
                referenceId: contactState.referenceId,
                onDismiss: () =>
                    ref.read(contactProvider.notifier).clearStatus(),
              ),
            ],
            const SizedBox(height: 18),
            CustomTextField(
              controller: _nameController,
              label: 'Full Name',
              hintText: 'Enter your full name',
              prefixIcon: Icons.person_outline_rounded,
              textInputAction: TextInputAction.next,
              validator: Validators.name,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              controller: _emailController,
              label: 'Email Address',
              hintText: 'you@example.com',
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: Validators.email,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              controller: _phoneController,
              label: 'Phone Number',
              hintText: 'Enter 10-digit phone number',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(10),
              ],
              validator: Validators.phone,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              controller: _subjectController,
              label: 'Subject',
              hintText: 'Order inquiry, restaurant partnership, or feedback',
              prefixIcon: Icons.subject_rounded,
              textInputAction: TextInputAction.next,
              validator: Validators.subject,
            ),
            const SizedBox(height: 14),
            CustomTextField(
              controller: _messageController,
              label: 'Message',
              hintText: 'Write your message here...',
              prefixIcon: Icons.chat_bubble_outline_rounded,
              maxLines: 4,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              validator: Validators.message,
            ),
            const SizedBox(height: 20),
            CustomButton(
              title: 'Submit Message',
              icon: Icons.send_rounded,
              width: double.infinity,
              loading: contactState.isSubmitting,
              onPressed: _submitForm,
            ),
          ],
        ),
      ),
    );
  }
}

class _SuccessBanner extends StatelessWidget {
  const _SuccessBanner({
    required this.message,
    required this.referenceId,
    required this.onDismiss,
  });

  final String message;
  final String? referenceId;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.successLight,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        border: Border.all(color: AppColors.success.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: AppColors.success,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.primaryText,
                    fontWeight: FontWeight.w600,
                    fontSize: 13.5,
                  ),
                ),
                if (referenceId != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Reference ID: $referenceId',
                    style: const TextStyle(
                      color: AppColors.success,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            onPressed: onDismiss,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: const Icon(
              Icons.close_rounded,
              size: 18,
              color: AppColors.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
