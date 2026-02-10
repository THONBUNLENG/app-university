import 'package:flutter/material.dart';

mixin AppColor {
  // CORE BRAND
  static const Color primaryColor = Color(0xFF4A2A73);
  static const Color accentGold = Color(0xFFD4AF37);
  static const Color lightGold = Color(0xFFF1D592);

  // BACKGROUNDS
  static const Color backgroundColor = Color(0xFF0F0F12);
  static const Color surfaceColor = Color(0xFF1C1B21);
  static const Color darkBg = Color(0xFF0F0F0F);

  // GLASS EFFECT
  static Color glassWhite = Colors.white.withValues(alpha: 0.08);
  static Color glassBorder = Colors.white.withValues(alpha: 0.15);

  // EXTRA COLORS
  static const Color brandOrange = Color(0xFFD85D22);
  static const Color primaryTeal = Color(0xFF008080);

  // STATUS COLORS (FOR LEAVE LIST)
  static const Color successSurface = Color(0xFF1E2D24);
  static const Color successText = Color(0xFF4CAF50);

  static const Color errorSurface = Color(0xFF2A1B1B);
  static const Color errorText = Color(0xFFE53935);

  static const Color warningSurface = Color(0xFF2A2415);
  static const Color warningText = Color(0xFFFFB300);

  // LIGHT THEME (OPTIONAL)
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Colors.white;

  // MATERIAL SWATCH
  static const MaterialColor primarySwatch = MaterialColor(
    0xFF4A2A73,
    <int, Color>{
      50:  Color(0xFFF1EBF7),
      100: Color(0xFFDCCCE8),
      200: Color(0xFFC5AAD7),
      300: Color(0xFFA982C2),
      400: Color(0xFF9163B2),
      500: Color(0xFF4A2A73),
      600: Color(0xFF43256B),
      700: Color(0xFF3A1F60),
      800: Color(0xFF321956),
      900: Color(0xFF230F43),
    },
  );
}

class BrandGradient {
  static const LinearGradient luxury = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4A2A73),
      Color(0xFF6B3A93),
      Color(0xFF8B2682),
    ],
  );

  static const LinearGradient goldMetallic = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFB8860B),
      Color(0xFFD4AF37),
      Color(0xFFF1D592),
    ],
  );
}
