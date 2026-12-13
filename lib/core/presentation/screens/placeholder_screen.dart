import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_text_styles.dart';

/// Stand-in for a screen that isn't built yet. Replace the screen's body
/// with the real content later; nothing else needs to change.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    this.showAppBar = false,
  });

  final String title;

  /// true for pages opened on top of a tab (they need a back button).
  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: showAppBar
          ? AppBar(
        title: Text(title),
        backgroundColor: AppColors.appBackground,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      )
          : null,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: AppTextStyles.authSubtitle),
            const SizedBox(height: AppSpacing.xs),
            const Text('Coming soon', style: AppTextStyles.fieldHint),
          ],
        ),
      ),
    );
  }
}