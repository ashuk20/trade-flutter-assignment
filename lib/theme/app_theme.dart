import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppTheme {
  AppTheme._();

  static const Color background = Color(0xFF0A0E1A);
  static const Color surface = Color(0xFF111827);
  static const Color surfaceElevated = Color(0xFF1C2333);
  static const Color divider = Color(0xFF1E2D45);

  static const Color accent = Color(0xFF00C2FF);
  static const Color accentDim = Color(0xFF0A4A6E);

  static const Color gain = Color(0xFF0A4A6E);
  static const Color gainbg = Color(0x1400D68F);
  static const Color loss = Color(0xFFFF4D6A);
  static const Color lossbg = Color(0x14FF4D6A);

  static const Color textPrimary = Color(0xFFE8EDF5);
  static const Color textSecondary = Color(0xFF6B7FA3);
  static const Color textMuted = Color(0xFF3D506B);

  static TextTheme get textTheme =>
      GoogleFonts.spaceGroteskTextTheme().copyWith(
        bodyMedium: GoogleFonts.ibmPlexMono(
          color: textPrimary,
          fontSize: 13,
          letterSpacing: 0,
        ),
      );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: accent,
      surface: surface,
      onSurface: textPrimary,
    ),
    dividerColor: divider,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: GoogleFonts.spaceGrotesk(
        color: textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
      ),
      iconTheme: const IconThemeData(color: textSecondary),
    ),
  );
}
