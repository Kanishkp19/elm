import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.bgPrimary,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accentBlue,
        secondary: AppColors.accentGold,
        error: AppColors.accentRed,
        surface: AppColors.bgSurface,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: GoogleFonts.soraTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.crimsonText(
          fontSize: 48,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.5,
        ),
        displayMedium: GoogleFonts.crimsonText(
          fontSize: 36,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        headlineLarge: GoogleFonts.sora(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: -0.3,
        ),
        headlineMedium: GoogleFonts.sora(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleLarge: GoogleFonts.sora(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        titleMedium: GoogleFonts.sora(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
        bodyLarge: GoogleFonts.sora(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
        ),
        bodyMedium: GoogleFonts.sora(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
        ),
        bodySmall: GoogleFonts.sora(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: AppColors.textMuted,
        ),
        labelLarge: GoogleFonts.sora(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          letterSpacing: 0.5,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: GoogleFonts.sora(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      dividerColor: AppColors.border,
      cardTheme: const CardThemeData(
        color: AppColors.bgCard,
        elevation: 0,
      ),
    );
  }

  // Typography helpers
  static TextStyle get heroTitle => GoogleFonts.crimsonText(
    fontSize: 52,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -1,
    height: 1.1,
  );

  static TextStyle get chapterTitle => GoogleFonts.crimsonText(
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontStyle: FontStyle.italic,
    letterSpacing: -0.3,
  );

  static TextStyle get uiLabel => GoogleFonts.sora(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.8,
  );

  static TextStyle get monoSmall => const TextStyle(
    fontFamily: 'monospace',
    fontSize: 12,
    color: AppColors.dashcamHud,
    letterSpacing: 1.2,
  );

  static TextStyle get handwritten => GoogleFonts.caveat(
    fontSize: 18,
    color: AppColors.inkColor,
    height: 1.6,
  );

  static TextStyle get handwrittenSmall => GoogleFonts.caveat(
    fontSize: 14,
    color: AppColors.inkColor,
    height: 1.5,
  );
}

// ── Shared decorations ────────────────────────────────────────────────────────
class AppDecorations {
  static BoxDecoration get glassCard => BoxDecoration(
    color: AppColors.bgCard.withOpacity(0.85),
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: AppColors.border, width: 1),
  );

  static BoxDecoration glowBorder(Color color, {double radius = 14}) => BoxDecoration(
    color: AppColors.bgCard,
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: color.withOpacity(0.6), width: 1.5),
    boxShadow: [
      BoxShadow(color: color.withOpacity(0.15), blurRadius: 20, spreadRadius: 2),
    ],
  );

  static BoxDecoration get phoneFrame => BoxDecoration(
    color: AppColors.phoneBg,
    borderRadius: BorderRadius.circular(44),
    border: Border.all(color: const Color(0xFF2A2A2A), width: 2),
    boxShadow: [
      const BoxShadow(color: Color(0x66000000), blurRadius: 40, spreadRadius: 8),
    ],
  );

  // Physical object sitting on the desk — top-lit bevel, long soft shadow.
  // The single biggest "this is a real thing, not a flat card" cue.
  static BoxDecoration deskObject({
    required Color surface,
    Color? edge,
    double radius = 14,
    bool lit = false,
    Color litColor = AppColors.accentBlue,
  }) =>
      BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(surface, Colors.white, 0.06)!, // top-left catches lamp
            surface,
            Color.lerp(surface, Colors.black, 0.25)!,  // bottom-right in shadow
          ],
          stops: const [0, 0.5, 1],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: lit ? litColor.withOpacity(0.45) : (edge ?? AppColors.border),
          width: 1,
        ),
        boxShadow: [
          // Contact shadow — grounds the object on the surface.
          BoxShadow(
            color: Colors.black.withOpacity(0.55),
            blurRadius: 24,
            spreadRadius: -4,
            offset: const Offset(6, 12),
          ),
          // Warm rim bounce or cool active glow.
          BoxShadow(
            color: lit
                ? litColor.withOpacity(0.22)
                : AppColors.accentGold.withOpacity(0.05),
            blurRadius: 20,
            spreadRadius: lit ? 1 : -6,
            offset: const Offset(-2, -4),
          ),
        ],
      );
}
