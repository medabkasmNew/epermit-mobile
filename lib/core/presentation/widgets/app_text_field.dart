import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';


/// Rounded dark input with a leading icon. Generic: knows nothing about
/// badges or passwords; the caller configures keyboard, formatters, validation.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.hint,
    required this.prefixIcon,
    this.controller,
    this.focusNode,
    this.suffix,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.validator,
    this.onFieldSubmitted,
    this.autofillHints,
    this.enabled = true,
    this.autocorrect = true,
    this.enableSuggestions = true,
  });

  final String hint;
  final IconData prefixIcon;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final Widget? suffix;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onFieldSubmitted;
  final Iterable<String>? autofillHints;
  final bool enabled;
  final bool autocorrect;
  final bool enableSuggestions;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppRadius.lg),
    borderSide: BorderSide(color: color, width: AppSizes.borderWidth),
  );

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      maxLength: maxLength,
      validator: validator,
      onFieldSubmitted: onFieldSubmitted,
      autofillHints: autofillHints,
      enabled: enabled,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      style: AppTextStyles.fieldText,
      cursorColor: AppColors.primary,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: AppTextStyles.fieldHint,
        errorStyle: AppTextStyles.fieldError,
        counterText: '', // hide the "0/4" counter that maxLength adds
        filled: true,
        fillColor: AppColors.surfaceDark,
        contentPadding: const EdgeInsets.symmetric(
          vertical: AppSpacing.lg + AppSpacing.xs,
          horizontal: AppSpacing.lg,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.xl,
            right: AppSpacing.md,
          ),
          child: Icon(prefixIcon, color: AppColors.textBody, size: AppSizes.iconMd),
        ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: suffix == null
            ? null
            : Padding(
          padding: const EdgeInsets.only(right: AppSpacing.sm),
          child: suffix,
        ),
        enabledBorder: _border(AppColors.border),
        focusedBorder: _border(AppColors.primaryLine),
        errorBorder: _border(AppColors.danger),
        focusedErrorBorder: _border(AppColors.danger),
        disabledBorder: _border(AppColors.divider),
      ),
    );
  }
}