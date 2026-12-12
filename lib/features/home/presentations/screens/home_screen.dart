import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/error_message.dart';
import '../../../../core/presentation/widgets/app_primary_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../auth/controllers/logout_notifier.dart';


/// Placeholder home, only here to test login and logout.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final logout = ref.watch(logoutProvider);

    ref.listen(logoutProvider, (_, next) {
      if (next.hasError && !next.isLoading) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage(next.error!))),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.appBackground,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Home', style: TextStyle(color: AppColors.textPrimary, fontSize: 32)),
              const SizedBox(height: AppSpacing.xxl),
              AppPrimaryButton(
                label: 'Logout',
                trailingIcon: Icons.logout,
                isLoading: logout.isLoading,
                onPressed: () => ref.read(logoutProvider.notifier).logout(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}