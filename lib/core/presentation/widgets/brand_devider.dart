import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

/// ──── TEXT ────  A label between two gold lines that fade away from it.
class BrandDivider extends StatelessWidget {
  const BrandDivider({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: _FadingLine(fadeToLeft: true)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(text, style: AppTextStyles.brandLine),
        ),
        const Expanded(child: _FadingLine(fadeToLeft: false)),
      ],
    );
  }
}

class _FadingLine extends StatelessWidget {
  const _FadingLine({required this.fadeToLeft});

  final bool fadeToLeft;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.borderWidth,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          // The line is strongest next to the text and fades outward.
          begin: fadeToLeft ? Alignment.centerRight : Alignment.centerLeft,
          end: fadeToLeft ? Alignment.centerLeft : Alignment.centerRight,
          colors: const [AppColors.primary, Colors.transparent],
        ),
      ),
    );
  }
}