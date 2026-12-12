import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/presentation/widgets/app_link_button.dart';
import '../../../../core/presentation/widgets/app_password_field.dart';
import '../../../../core/presentation/widgets/app_primary_button.dart';
import '../../../../core/presentation/widgets/app_text_field.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';


/// Badge + password form. Plain widget: no Riverpod, no API.
/// The screen owns the controllers and decides what happens on submit.
class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.formKey,
    required this.badgeController,
    required this.passwordController,
    required this.onSubmit,
    required this.onForgotPassword,
    this.isLoading = false,
    this.errorMessage,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController badgeController;
  final TextEditingController passwordController;

  /// Called only after local validation passes.
  final VoidCallback onSubmit;
  final VoidCallback onForgotPassword;

  final bool isLoading;

  /// Server-side error (wrong credentials, network...), shown above the button.
  final String? errorMessage;

  static const int _badgeLength = 4;

  static String? _validateBadge(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Badge number is required';
    if (v.length != _badgeLength) return 'Badge number must be $_badgeLength digits';
    return null;
  }

  static String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    return null;
  }

  void _submit(BuildContext context) {
    if (isLoading) return;
    FocusScope.of(context).unfocus();
    if (formKey.currentState?.validate() ?? false) {
      onSubmit();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(
              controller: badgeController,
              hint: 'Badge number',
              prefixIcon: Icons.badge_outlined,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              maxLength: _badgeLength,
              autofillHints: const [AutofillHints.username],
              autocorrect: false,
              enableSuggestions: false,
              enabled: !isLoading,
              validator: _validateBadge,
            ),
            const SizedBox(height: AppSpacing.lg),

            AppPasswordField(
              controller: passwordController,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submit(context),
              enabled: !isLoading,
              validator: _validatePassword,
            ),
            const SizedBox(height: AppSpacing.sm),

            Align(
              alignment: Alignment.centerRight,
              child: AppLinkButton(
                label: 'Forgot Password ?',
                onPressed: isLoading ? null : onForgotPassword,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            if (errorMessage != null) ...[
              Text(
                errorMessage!,
                style: AppTextStyles.fieldError,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
            ],

            AppPrimaryButton(
              label: 'Login',
              trailingIcon: Icons.arrow_forward,
              isLoading: isLoading,
              onPressed: () => _submit(context),
            ),
          ],
        ),
      ),
    );
  }
}