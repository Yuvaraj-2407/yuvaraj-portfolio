import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  /// Set to false in tests so text styles don't try to download fonts.
  static bool useGoogleFonts = true;

  /// Display face for headings: geometric and techy.
  static TextStyle _poppins(TextStyle style) =>
      useGoogleFonts ? GoogleFonts.spaceGrotesk(textStyle: style) : style;

  static TextStyle _inter(TextStyle style) =>
      useGoogleFonts ? GoogleFonts.inter(textStyle: style) : style;

  static TextStyle mono(TextStyle style) =>
      useGoogleFonts ? GoogleFonts.jetBrainsMono(textStyle: style) : style;

  static const Color background = Color(0xFF070B14);
  static const Color backgroundDeep = Color(0xFF050810);
  static const Color surface = Color(0xFF121827);
  static const Color surfaceElevated = Color(0xFF1A2235);
  static const Color border = Color(0xFF2D3A52);

  static const Color primary = Color(0xFF7C6CFF);
  static const Color secondary = Color(0xFF22D3EE);
  static const Color tertiary = Color(0xFFFF6B9D);
  static const Color accent = primary;
  static const Color amber = Color(0xFFFBBF24);
  static const Color mint = Color(0xFF34D399);

  /// Accent pairs used to give each featured project its own colour.
  static const List<(Color, Color)> accents = [
    (primary, Color(0xFFB794F6)),
    (secondary, Color(0xFF3B82F6)),
    (tertiary, Color(0xFFF97316)),
    (mint, secondary),
  ];

  static const LinearGradient auroraGradient = LinearGradient(
    colors: [primary, secondary, tertiary, primary],
    stops: [0, 0.4, 0.75, 1],
  );

  static const Color textPrimary = Color(0xFFF8FAFF);
  static const Color textSecondary = Color(0xFFC5CEDD);
  static const Color textMuted = Color(0xFF8D99AE);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A2235), Color(0xFF121827)],
  );

  static const LinearGradient heroGlow = LinearGradient(
    colors: [Color(0x337C6CFF), Color(0x0022D3EE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const double radiusSm = 12;
  static const double radiusMd = 16;
  static const double radiusLg = 24;

  static TextStyle get displayLarge => _poppins(
    const TextStyle(
      fontSize: 76,
      fontWeight: FontWeight.w700,
      letterSpacing: -2.5,
      color: textPrimary,
      height: 1.05,
    ),
  );

  static TextStyle get displayMedium => _poppins(
    const TextStyle(
      fontSize: 38,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.8,
      color: textPrimary,
    ),
  );

  static TextStyle get sectionTitle => _poppins(
    const TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.w700,
      color: textPrimary,
      letterSpacing: -1.2,
    ),
  );

  static TextStyle get cardTitle => _poppins(
    const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: textPrimary,
    ),
  );

  static TextStyle get body => _inter(
    const TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w400,
      color: textSecondary,
      height: 1.75,
      letterSpacing: 0.1,
    ),
  );

  static TextStyle get label => _inter(
    const TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: textMuted,
      letterSpacing: 0.3,
    ),
  );

  static BoxDecoration cardDecoration({
    bool highlighted = false,
    Color? glowColor,
  }) {
    final glow = glowColor ?? primary;
    return BoxDecoration(
      gradient: surfaceGradient,
      borderRadius: BorderRadius.circular(radiusMd),
      border: Border.all(
        color: highlighted ? glow.withValues(alpha: 0.55) : border,
        width: highlighted ? 1.5 : 1,
      ),
      boxShadow: highlighted
          ? [
              BoxShadow(
                color: glow.withValues(alpha: 0.18),
                blurRadius: 28,
                spreadRadius: 0,
                offset: const Offset(0, 12),
              ),
            ]
          : [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
    );
  }
}
