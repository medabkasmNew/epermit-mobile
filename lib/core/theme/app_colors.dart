import 'package:flutter/painting.dart';

class AppColors {
  AppColors._();

  // ── Backgrounds ─────────────────────────────────────────────
  static const Color appBackground = Color(0xFF0A0B0B);
  static const Color mainBackground = Color(0xFF0F1111);
  static const Color scrim = Color(0xD90F1111);     // dark overlay on the photo
  static const Color scrimSoft = Color(0x8C0F1111); // 55 % tint over the photo

  // ── Surfaces ────────────────────────────────────────────────
  static const Color surface = Color(0xFF111313);
  static const Color surfaceDark = Color(0xFF080A0A);
  static const Color surfaceButton = Color(0xFF131616);
  static const Color surfaceCard = Color(0xFF1F1F1F);

  // ── Borders ─────────────────────────────────────────────────
  static const Color border = Color(0xFF383B3A);
  static const Color divider = Color(0xFF3A3D3D);
  static const Color borderStrong = Color(0xFF4A4D4D);

  // ── Brand / accent ──────────────────────────────────────────
  static const Color primary = Color(0xFFE5A82A);
  static const Color primarySurface = Color(0xFF38290B);
  static const Color primaryStrong = Color(0xD9E5A82A); // 85 %
  static const Color primaryLine = Color(0x99E5A82A);   // 60 %
  static const Color primaryFaint = Color(0x59E5A82A);  // 35 %
  static const Color brandRed = Color(0xFFE31E24); // Tosyali logo red (titles, accents)
  // ── Status ──────────────────────────────────────────────────
  static const Color success = Color(0xFF61C879);
  static const Color warning = Color(0xFFF68A0F);
  static const Color danger = Color(0xFFE5262B);
  static const Color successSurface = Color(0x3361C879); // 20 %
  static const Color warningSurface = Color(0x33F68A0F); // 20 %

  // ── Text ────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSubtle = Color(0xFFD0D0D0);
  static const Color textBody = Color(0xFFE5E5E5);
  static const Color textMuted = Color(0xFFB5B5B5);
  static const Color successGlow = Color(0xFFFF2638); // 60 %

  static const Color dangerSurface = Color(0x33E5262B); // 20 %, tint behind logout
  static const Color dangerLine = Color(0x80E5262B);    // 50 %, logout border

  // ── Raised surfaces (3D tiles) ──────────────────────────────
  static const Color surfaceRaisedTop = Color(0xFF2B2E2E);
  static const Color surfaceRaisedBottom = Color(0xFF151717);
  static const Color rimLight = Color(0x55FFFFFF);  // lit top edge
  static const Color rimFaint = Color(0x14FFFFFF);  // bottom edge
  static const Color shadow = Color(0x99000000);

  static const Color dangerRaisedTop = Color(0xFF3A1417);
  static const Color dangerRaisedBottom = Color(0xFF1C0A0C);
  static const Color primaryDeep = Color(0xFF8A6414); // dark end of the gold ring

}