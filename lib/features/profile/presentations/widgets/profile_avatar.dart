import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Default profile picture: a gold-ringed circle with the user's initials,
/// and a camera button on its bottom-right corner (always shown).
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.initials,
    this.onCameraTap,
  });

  final String initials;

  /// null = the button is shown but does nothing yet (no photo upload).
  final VoidCallback? onCameraTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.avatarSize,
      height: AppSizes.avatarSize,
      child: Stack(
        clipBehavior: Clip.none, // the camera button overlaps the ring
        children: [
          // Outer circle: the gold gradient ring (its padding is the ring width).
          Container(
            width: AppSizes.avatarSize,
            height: AppSizes.avatarSize,
            padding: const EdgeInsets.all(AppSizes.avatarRing),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [AppColors.primary, AppColors.primaryDeep],
              ),
              boxShadow: [
                // Soft gold halo around the ring.
                BoxShadow(
                  color: AppColors.primaryFaint,
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            // Inner circle: dark, slightly lighter in the middle.
            child: Container(
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  radius: 0.9,
                  colors: [AppColors.surfaceRaisedTop, AppColors.surfaceDark],
                ),
              ),
              child: Text(initials, style: AppTextStyles.avatarInitials),
            ),
          ),
          Positioned(
            right: -AppSpacing.xs,
            bottom: 0,
            child: Semantics(
              button: true,
              label: 'Change profile photo',
              child: Material(
                color: AppColors.primary,
                // Dark ring around the button separates it from the avatar ring.
                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.appBackground, width: 2),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onCameraTap,
                  child: const SizedBox(
                    width: AppSizes.cameraButtonSize,
                    height: AppSizes.cameraButtonSize,
                    child: Icon(
                      Icons.photo_camera,
                      size: AppSizes.cameraIconSize,
                      color: AppColors.surfaceDark,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}