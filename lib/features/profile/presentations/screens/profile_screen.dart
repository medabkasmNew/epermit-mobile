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
import '../../../auth/controllers/current_user_notifier.dart';
import '../../../auth/controllers/logout_notifier.dart';
import '../../../auth/data/current_user.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_menu_tile.dart';
import '../widgets/profile_stats_row.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);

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
          user.when(
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
            error: (error, _) => _LoadError(
              message: errorMessage(error),
              onRetry: () => ref.read(currentUserProvider.notifier).reload(),
            ),
            data: (u) => u == null ? const SizedBox.shrink() : _Content(user: u),
          ),
        ],
      ),
    );
  }
}

class _Content extends ConsumerWidget {
  const _Content({required this.user});

  final CurrentUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loggingOut = ref.watch(logoutProvider).isLoading;

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: ProfileHeader(
            name: user.fullName.isEmpty ? user.badgeNumber : user.fullName,
            role: user.role,
            initials: user.initials,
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
                      value: user.badgeNumber,
                    ),
                    ProfileStat(
                      icon: Icons.person_outline,
                      label: 'Role',
                      value: user.role,
                    ),
                    const ProfileStat(
                      icon: Icons.verified_user_outlined,
                      label: 'Permits',
                      value: '-', // comes with the profile endpoint
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl), // minimum gap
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