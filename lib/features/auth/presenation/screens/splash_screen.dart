import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

/// Shown while the app reads the stored session at startup.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.appBackground,
      body: Center(child: CircularProgressIndicator(color: AppColors.primary)),
    );
  }
}