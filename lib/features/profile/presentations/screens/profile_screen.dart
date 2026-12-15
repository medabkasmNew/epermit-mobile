import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/network/error_message.dart';
import '../../../../core/presentation/widgets/app_link_button.dart';
import '../../../../core/presentation/widgets/corner_accent.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../auth/controllers/logout_notifier.dart';
import '../../controllers/profile_notifier.dart';
import '../../data/profile.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';
import '../widgets/profile_stats_row.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);

    ref.listen(logoutProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage(next.error!))),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Behind the content: the tiles sit on top of it.
          const Positioned(
            right: 0,
            bottom: 0,
            child: CornerAccent(corner: AccentCorner.bottomRight, size: 200),
          ),
          profile.when(
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
            error: (error, _) => _LoadError(
              message: errorMessage(error),
              onRetry: () => ref.read(profileProvider.notifier).reload(),
            ),
            data: (p) => p == null ? const SizedBox.shrink() : _Content(profile: p),
          ),
        ],
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loggingOut = ref.watch(logoutProvider).isLoading;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: ProfileHeader(
            name: profile.fullName.isEmpty ? profile.badgeNumber : profile.fullName,
            role: profile.role,
            roleDisplay: profile.roleDisplay,
            initials: profile.initials,
            pictureUrl: profile.profilePicUrl,
            subtitle: 'TOSYALI ALGERIE',
            // Hidden entry to the debug panel, in debug builds only.
            onLongPress: kDebugMode ? () => context.push(AppRoutes.debug) : null,
          ),
        ),
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.md,
            ),
            child: Column(
              children: [
                ProfileStatsRow(
                  stats: [
                    ProfileStat(
                      icon: Icons.badge_outlined,
                      label: 'Badge',
                      value: profile.badgeNumber,
                    ),
                    ProfileStat(
                      icon: Icons.person_outline,
                      label: 'Role',
                      value: profile.roleDisplay.isEmpty
                          ? profile.role
                          : profile.roleDisplay,
                    ),
                    ProfileStat(
                      icon: Icons.verified_user_outlined,
                      label: 'Permits',
                      value: '${profile.permitsNumber}',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md), // minimum gap
                const Spacer(),
                ProfileMenuTile(
                  icon: Icons.lock_outline,
                  label: 'Change Password',
                  onTap: () => context.go(AppRoutes.changePassword),
                ),
                const SizedBox(height: AppSpacing.md),
                ProfileMenuTile(
                  icon: Icons.logout,
                  label: 'Logout',
                  danger: true,
                  onTap: loggingOut
                      ? null
                      : () => ref.read(logoutProvider.notifier).logout(),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: ProfileMenuTile(
                        icon: Icons.phone_outlined,
                        label: 'Contact',
                        onTap: () => context.go(AppRoutes.contact),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: ProfileMenuTile(
                        icon: Icons.info_outline,
                        label: 'About',
                        onTap: () => context.go(AppRoutes.about),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LoadError extends StatelessWidget {
  const _LoadError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              style: const TextStyle(color: AppColors.danger),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.md),
            AppLinkButton(label: 'Retry', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}