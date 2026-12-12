import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';


/// Full-width gold action button with optional trailing icon and a loading state.
///
/// - [onPressed] null   → disabled (faded)
/// - [isLoading] true   → spinner, taps ignored, keeps full colour and size
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.trailingIcon,
    this.isLoading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? trailingIcon;
  final bool isLoading;

  /// Stretch to the parent's width.
  final bool expand;

  static const double _spinnerSize = 22;
  static const double _spinnerStroke = 2.5;

  @override
  Widget build(BuildContext context) {
    final child = isLoading
        ? const SizedBox(
      key: ValueKey('loading'),
      width: _spinnerSize,
      height: _spinnerSize,
      child: CircularProgressIndicator(
        strokeWidth: _spinnerStroke,
        color: AppColors.surfaceDark,
      ),
    )
        : Row(
      key: const ValueKey('label'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.button),
        if (trailingIcon != null) ...[
          const SizedBox(width: AppSpacing.md),
          Icon(trailingIcon, color: AppColors.surfaceDark, size: AppSizes.iconMd),
        ],
      ],
    );

    return SizedBox(
      width: expand ? double.infinity : null,
      height: AppSizes.buttonHeight,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          // While loading the button is technically disabled, but must look active
          disabledBackgroundColor: isLoading ? AppColors.primary : AppColors.primaryFaint,
          foregroundColor: AppColors.surfaceDark,
          disabledForegroundColor: AppColors.surfaceDark,
          overlayColor: AppColors.surfaceDark,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        ),
        child: AnimatedSwitcher(
          duration: AppMotion.fast,
          switchInCurve: AppMotion.curve,
          child: child,
        ),
      ),
    );
  }
}