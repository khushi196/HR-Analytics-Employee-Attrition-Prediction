// lib/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bgBase    = Color(0xFF0A0D14);
  static const bgSurface = Color(0xFF0F1320);
  static const bgCard    = Color(0xFF141928);
  static const bgCardHov = Color(0xFF1A2135);

  static const primary   = Color(0xFF6366F1);
  static const primaryL  = Color(0xFF818CF8);
  static const danger    = Color(0xFFF43F5E);
  static const warning   = Color(0xFFF59E0B);
  static const success   = Color(0xFF10B981);
  static const info      = Color(0xFF38BDF8);
  static const purple    = Color(0xFFA855F7);
  static const teal      = Color(0xFF14B8A6);
  static const orange    = Color(0xFFFB923C);

  static const textPrimary   = Color(0xFFF1F5F9);
  static const textSecondary = Color(0xFF94A3B8);
  static const textMuted     = Color(0xFF475569);
  static const border        = Color(0x12FFFFFF);
  static const borderBright  = Color(0x20FFFFFF);

  static const deptColors = [
    primary, danger, warning, success,
    info, purple, teal, orange,
  ];
}

class AppTheme {
  static ThemeData get dark {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bgBase,
      colorScheme: const ColorScheme.dark(
        primary:   AppColors.primary,
        secondary: AppColors.purple,
        error:     AppColors.danger,
        surface:   AppColors.bgCard,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      cardTheme: const CardThemeData(
        color: AppColors.bgCard,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          side: BorderSide(color: AppColors.border),
        ),
      ),
      dividerColor: AppColors.border,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        hintStyle: const TextStyle(color: AppColors.textMuted),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(const Color(0xFF2A3350)),
        radius: const Radius.circular(99),
      ),
    );
  }
}
