import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

/// Profile picture: a gold-ringed circle showing the user's photo, or their
/// initials when there is no photo (or while it loads, or if it fails).
/// A camera button sits on the bottom-right corner (always shown).
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.initials,
    this.pictureUrl,
    this.onCameraTap,
  });

  final String initials;

  /// Full URL of the photo, or null to show the initials.
  final String? pictureUrl;

  /// null = the button is shown but does nothing yet.
  final VoidCallback? onCameraTap;

  @override
  Widget build(BuildContext context) {
    final url = pictureUrl;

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
                BoxShadow(
                  color: AppColors.primaryFaint,
                  blurRadius: 24,
                  spreadRadius: 2,
                ),
              ],
            ),
            // Inner circle: dark, with the photo (or the initials) clipped to it.
            child: Container(
              alignment: Alignment.center,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  radius: 0.9,
                  colors: [AppColors.surfaceRaisedTop, AppColors.surfaceDark],
                ),
              ),
              child: url == null
                  ? _Initials(initials)
                  : SizedBox.expand(
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  // Decode at a small size: the avatar is tiny.
                  cacheWidth: 256,
                  // No flicker when the URL changes after an upload.
                  gaplessPlayback: true,
                  loadingBuilder: (context, child, progress) =>
                  progress == null ? child : _Initials(initials),
                  errorBuilder: (_, __, ___) => _Initials(initials),
                ),
              ),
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

class _Initials extends StatelessWidget {
  const _Initials(this.initials);

  final String initials;

  @override
  Widget build(BuildContext context) =>
      Center(child: Text(initials, style: AppTextStyles.avatarInitials));
}