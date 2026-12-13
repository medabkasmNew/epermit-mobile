import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

/// A full-width rounded menu row: icon circle, label, chevron.
/// [danger] gives the red variant used for Logout.
class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final accent = danger ? AppColors.danger : AppColors.primary;

    return Material(
      color: danger ? AppColors.dangerSurface : AppColors.surfaceCard,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        side: BorderSide(
          color: danger ? AppColors.dangerLine : AppColors.border,
          width: AppSizes.borderWidth,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: AppSizes.menuTileHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(
              children: [
                Container(
                  width: AppSizes.menuIconCircle,
                  height: AppSizes.menuIconCircle,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surfaceDark,
                  ),
                  child: Icon(icon, color: accent, size: AppSizes.iconMd),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Text(
                    label,
                    style: AppTextStyles.menuLabel.copyWith(
                      color: danger ? AppColors.danger : AppColors.textPrimary,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: danger ? AppColors.danger : AppColors.textSubtle,
                ),
                const SizedBox(width: AppSpacing.sm),
              ],
            ),
          ),
        ),
      ),
    );
  }
}