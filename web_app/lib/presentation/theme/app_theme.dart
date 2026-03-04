import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({
    required this.accent,
    required this.surfaceAlt,
    required this.success,
    required this.warning,
  });

  final Color accent;
  final Color surfaceAlt;
  final Color success;
  final Color warning;

  @override
  BrandColors copyWith({
    Color? accent,
    Color? surfaceAlt,
    Color? success,
    Color? warning,
  }) {
    return BrandColors(
      accent: accent ?? this.accent,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      success: success ?? this.success,
      warning: warning ?? this.warning,
    );
  }

  @override
  BrandColors lerp(ThemeExtension<BrandColors>? other, double t) {
    if (other is! BrandColors) {
      return this;
    }
    return BrandColors(
      accent: Color.lerp(accent, other.accent, t) ?? accent,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t) ?? surfaceAlt,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
    );
  }
}

ThemeData buildLightTheme() {
  final base = ThemeData(
    colorSchemeSeed: const Color(0xFF0A6C74),
    brightness: Brightness.light,
    useMaterial3: true,
  );
  return base.copyWith(
    textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme),
    extensions: const [
      BrandColors(
        accent: Color(0xFF0A6C74),
        surfaceAlt: Color(0xFFF2F5F5),
        success: Color(0xFF2E7D32),
        warning: Color(0xFFE0A800),
      ),
    ],
  );
}

ThemeData buildDarkTheme() {
  final base = ThemeData(
    colorSchemeSeed: const Color(0xFF0A6C74),
    brightness: Brightness.dark,
    useMaterial3: true,
  );
  return base.copyWith(
    textTheme: GoogleFonts.spaceGroteskTextTheme(base.textTheme),
    extensions: const [
      BrandColors(
        accent: Color(0xFF4FD1C5),
        surfaceAlt: Color(0xFF1C1F22),
        success: Color(0xFF4CAF50),
        warning: Color(0xFFFFC107),
      ),
    ],
  );
}
