import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

/// Credit line shown at the bottom of a screen.
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      const TextSpan(
        style: AppTextStyles.footer,
        children: [
          TextSpan(text: 'Created by Tosyali AI Department · '),
          TextSpan(
            text: 'TosOculus System',
            style: TextStyle(color: AppColors.primaryStrong),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}