
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

/// A full-width raised menu row: icon disc, label, chevron.
/// [danger] gives the red variant used for Logout.
class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
    this.size,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool danger;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final accent = danger ? AppColors.danger : AppColors.primary;
    final fillTop =
    danger ? AppColors.dangerRaisedTop : AppColors.surfaceRaisedTop;
    final fillBottom =
    danger ? AppColors.dangerRaisedBottom : AppColors.surfaceRaisedBottom;
    final rimTop = danger ? AppColors.dangerLine : AppColors.rimLight;

    return Container(
      // Outer layer: a 1 dp gradient rim (bright on top, faint below) + drop shadow.

      padding: const EdgeInsets.all(AppSizes.borderWidth),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.pill),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [rimTop, AppColors.rimFaint],
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: AppSizes.tileShadowBlur,
            offset: Offset(0, AppSizes.tileShadowOffset),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius:
        BorderRadius.circular(AppRadius.pill - AppSizes.borderWidth),
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            // Inner layer: the lit-from-above gradient fill.
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [fillTop, fillBottom],
              ),
            ),
            child: InkWell(
              onTap: onTap,
              child: SizedBox(
                height: size ?? AppSizes.menuTileHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                  ),
                  child: Row(
                    children: [
                      _IconDisc(icon: icon, color: accent),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: Text(
                          label,
                          style: AppTextStyles.menuLabel.copyWith(
                            color: danger
                                ? AppColors.danger
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: danger
                            ? AppColors.danger
                            : AppColors.textSubtle,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The raised circle behind the icon: its own gradient, ring and shadow.
class _IconDisc extends StatelessWidget {
  const _IconDisc({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.menuIconCircle,
      height: AppSizes.menuIconCircle,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.surfaceRaisedTop, AppColors.surfaceDark],
        ),
        border: Border.all(
          color: color.withValues(alpha: 0.4),
          width: AppSizes.borderWidth,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: AppSizes.iconMd),
    );
  }
}
