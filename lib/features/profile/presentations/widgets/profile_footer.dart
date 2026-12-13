import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Shield icon and the company / app version line.
class ProfileFooter extends StatelessWidget {
  const ProfileFooter({super.key, required this.text, this.onLongPress});

  final String text;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onLongPress: onLongPress,
      child: Column(
        children: [
          const Icon(
            Icons.verified_user_outlined,
            color: AppColors.primary,
            size: AppSizes.iconMd,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(text, style: AppTextStyles.fieldHint, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}