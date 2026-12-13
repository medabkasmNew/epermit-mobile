import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';


/// A word rendered in two colours: a neutral lead part and an accent part.
///
/// Examples:  e + Permit   →  "ePermit"
///            Tos + Oculus →  "TosOculus"
class TwoToneTitle extends StatelessWidget {
  const TwoToneTitle({
    super.key,
    required this.lead,
    required this.accent,
    this.style,
    this.accentColor = AppColors.brandRed,
    this.textAlign = TextAlign.start,
  });

  /// Neutral part, uses the colour of [style].
  final String lead;

  /// Highlighted part, uses [accentColor].
  final String accent;

  /// Base style for both parts. Defaults to [AppTextStyles.authTitle].
  final TextStyle? style;

  final Color accentColor;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final base = style ?? AppTextStyles.authTitle;

    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(text: lead),
          TextSpan(text: accent, style: TextStyle(color: accentColor)),
        ],
      ),
      textAlign: textAlign,
      maxLines: 1,
      overflow: TextOverflow.visible,
    );
  }
}