import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Exact design tokens extracted from CookSmart's Stitch DESIGN.md & tailwind.config.js.
class CookSmartColors {
  const CookSmartColors._();

  static const Color primary = Color(0xFFE5483F);
  static const Color onPrimary = Color(0xFF181818);
  static const Color surface = Color(0xFF0E0D0D);
  static const Color onSurface = Color(0xFFFFFFFF);
  static const Color surfaceContainer = Color(0xFF1A1818);
  static const Color surfaceContainerHigh = Color(0xFF262323);
  static const Color surfaceNav = Color(0xFF141212);
  static const Color onSurfaceMuted = Color(0xFFA8A29E);
  static const Color onSurfaceBody = Color(0xFFE7E5E4);
  static const Color navInactive = Color(0xFF8C8582);
  static const Color outline = Color(0xFF2E2B2B);
  static const Color desktopBackdrop = Color(0xFF070606);
}

class CookSmartRadius {
  const CookSmartRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double full = 9999;
}

class CookSmartSpace {
  const CookSmartSpace._();

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

class CookSmartText {
  const CookSmartText._();

  static TextStyle _base({
    required double size,
    required double heightPx,
    required FontWeight weight,
    double letterSpacing = 0,
    Color color = CookSmartColors.onSurface,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      height: heightPx / size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  static TextStyle headlineLg({Color color = CookSmartColors.onSurface}) =>
      _base(
        size: 26,
        heightPx: 32,
        weight: FontWeight.w700,
        letterSpacing: -0.5,
        color: color,
      );

  static TextStyle headlineMd({Color color = CookSmartColors.onSurface}) =>
      _base(
        size: 18,
        heightPx: 24,
        weight: FontWeight.w700,
        letterSpacing: -0.25,
        color: color,
      );

  static TextStyle titleMd({Color color = CookSmartColors.onSurface}) => _base(
        size: 16,
        heightPx: 22,
        weight: FontWeight.w600,
        color: color,
      );

  static TextStyle bodyMd({Color color = CookSmartColors.onSurfaceBody}) =>
      _base(
        size: 14,
        heightPx: 20,
        weight: FontWeight.w400,
        color: color,
      );

  static TextStyle labelLg({Color color = CookSmartColors.onSurface}) => _base(
        size: 14,
        heightPx: 18,
        weight: FontWeight.w600,
        color: color,
      );

  static TextStyle labelMd({Color color = CookSmartColors.onSurface}) => _base(
        size: 12,
        heightPx: 16,
        weight: FontWeight.w600,
        letterSpacing: 0.2,
        color: color,
      );

  static TextStyle labelSm({Color color = CookSmartColors.onSurfaceMuted}) =>
      _base(
        size: 12,
        heightPx: 14,
        weight: FontWeight.w500,
        letterSpacing: 0.2,
        color: color,
      );
}

ThemeData buildCookSmartTheme() {
  final fontFamily = GoogleFonts.plusJakartaSans().fontFamily;
  final baseTextTheme = ThemeData.dark().textTheme.apply(
        fontFamily: fontFamily,
        bodyColor: CookSmartColors.onSurfaceBody,
        displayColor: CookSmartColors.onSurface,
      );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: fontFamily,
    scaffoldBackgroundColor: CookSmartColors.surface,
    colorScheme: const ColorScheme.dark(
      primary: CookSmartColors.primary,
      onPrimary: CookSmartColors.onPrimary,
      surface: CookSmartColors.surface,
      onSurface: CookSmartColors.onSurface,
      surfaceContainer: CookSmartColors.surfaceContainer,
      surfaceContainerHigh: CookSmartColors.surfaceContainerHigh,
      outline: CookSmartColors.outline,
    ),
    textTheme: baseTextTheme,
    splashFactory: InkRipple.splashFactory,
  );
}
