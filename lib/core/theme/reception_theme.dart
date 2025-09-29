import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RxColors {
  static const headerBlue = Color(0xFF0F5679);
  static const headerBlueDark = Color(0xFF0B405B);
  static const panelBg = Color(0xFFF5F7FA);

  static const ok = Color(0xFF2E7D32);
  static const inBlue = Color(0xFF1E88E5);
  static const warn = Color(0xFFF59E0B);
  static const hold = Color(0xFF7C3AED);
  static const out = Color(0xFF8D6E63);
  static const danger = Color(0xFFDC2626);
  static const outline = Color(0xFFE2E8F0);
}

ThemeData receptionTheme() {
  final base = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: RxColors.panelBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: RxColors.headerBlue,
      primary: RxColors.headerBlue,
      secondary: RxColors.inBlue,
      background: RxColors.panelBg,
      surface: Colors.white,
      onSurface: const Color(0xFF0F172A),
      brightness: Brightness.light,
    ),
  );

  return base.copyWith(
    textTheme: GoogleFonts.interTextTheme(base.textTheme),
    appBarTheme: AppBarTheme(
      backgroundColor: RxColors.headerBlue,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: GoogleFonts.inter(
        fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white),
      actionsIconTheme: const IconThemeData(color: Colors.white),
      iconTheme: const IconThemeData(color: Colors.white),
    ),
    // 👇 Aquí el fix: usar CardThemeData en lugar de CardTheme
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0.5,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: RxColors.outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: RxColors.outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: RxColors.inBlue, width: 2),
      ),
    ),
    dividerTheme: const DividerThemeData(color: RxColors.outline, thickness: 1),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
