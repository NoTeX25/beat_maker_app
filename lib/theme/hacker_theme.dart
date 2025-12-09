import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HackerTheme {
  // Color palette
  static const Color matrixGreen = Color(0xFF00FF41);
  static const Color amber = Color(0xFFFFB000);
  static const Color darkBg = Color(0xFF0D0208);
  static const Color deepPurple = Color(0xFF1A1423);
  static const Color terminalGray = Color(0xFF2A2A2A);
  static const Color accentRed = Color(0xFFFF006E);
  
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      primaryColor: matrixGreen,
      colorScheme: ColorScheme.dark(
        primary: matrixGreen,
        secondary: amber,
        surface: deepPurple,
        error: accentRed,
        onPrimary: darkBg,
        onSecondary: darkBg,
        onSurface: matrixGreen,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.vt323(
          fontSize: 48,
          color: matrixGreen,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: GoogleFonts.vt323(
          fontSize: 36,
          color: matrixGreen,
        ),
        displaySmall: GoogleFonts.vt323(
          fontSize: 24,
          color: matrixGreen,
        ),
        headlineMedium: GoogleFonts.firaCode(
          fontSize: 20,
          color: matrixGreen,
          fontWeight: FontWeight.bold,
        ),
        bodyLarge: GoogleFonts.firaCode(
          fontSize: 16,
          color: matrixGreen,
        ),
        bodyMedium: GoogleFonts.firaCode(
          fontSize: 14,
          color: matrixGreen,
        ),
        labelLarge: GoogleFonts.firaCode(
          fontSize: 14,
          color: darkBg,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: matrixGreen,
          foregroundColor: darkBg,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero, // Sharp edges for retro look
          ),
          textStyle: GoogleFonts.firaCode(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: matrixGreen,
          side: const BorderSide(color: matrixGreen, width: 2),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
          ),
          textStyle: GoogleFonts.firaCode(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: terminalGray,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: matrixGreen, width: 2),
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: matrixGreen, width: 2),
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: amber, width: 2),
        ),
        labelStyle: GoogleFonts.firaCode(color: matrixGreen),
        hintStyle: GoogleFonts.firaCode(color: matrixGreen.withOpacity(0.5)),
      ),
      cardTheme: CardTheme(
        color: deepPurple,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
          side: BorderSide(color: matrixGreen, width: 2),
        ),
        elevation: 0,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: darkBg,
        foregroundColor: matrixGreen,
        elevation: 0,
        titleTextStyle: GoogleFonts.vt323(
          fontSize: 24,
          color: matrixGreen,
          fontWeight: FontWeight.bold,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: matrixGreen,
        inactiveTrackColor: terminalGray,
        thumbColor: amber,
        overlayColor: amber.withOpacity(0.3),
        trackHeight: 4,
      ),
      iconTheme: const IconThemeData(
        color: matrixGreen,
      ),
    );
  }
  
  // ASCII Art Decorations
  static const String asciiLogo = '''
╔══════════════════════════════════════════════╗
║   ▄▄▄▄· ▄▄▄ . ▄▄▄· ▄▄▄▄▄    • ▌ ▄ ·.  ▄▄▄· ║
║   ▐█ ▀█▪▀▄.▀·▐█ ▀█ •██      ·██ ▐███▪▐█ ▀█ ║
║   ▐█▀▀█▄▐▀▀▪▄▄█▀▀█  ▐█.▪    ▐█ ▌▐▌▐█·▄█▀▀█ ║
║   ██▄▪▐█▐█▄▄▌▐█ ▪▐▌ ▐█▌·    ██ ██▌▐█▌▐█ ▪▐▌║
║   ·▀▀▀▀  ▀▀▀  ▀  ▀  ▀▀▀     ▀▀  █▪▀▀▀ ▀  ▀ ║
╚══════════════════════════════════════════════╝
  ''';
  
  static const String asciiDivider = '═════════════════════════════════════════════';
  static const String asciiCornerTL = '╔';
  static const String asciiCornerTR = '╗';
  static const String asciiCornerBL = '╚';
  static const String asciiCornerBR = '╝';
  static const String asciiHorizontal = '═';
  static const String asciiVertical = '║';
  
  // Text effects
  static TextStyle glitchText(double fontSize, {Color? color}) {
    return GoogleFonts.vt323(
      fontSize: fontSize,
      color: color ?? matrixGreen,
      shadows: [
        Shadow(
          color: accentRed.withOpacity(0.3),
          offset: const Offset(-2, 0),
        ),
        Shadow(
          color: Colors.cyan.withOpacity(0.3),
          offset: const Offset(2, 0),
        ),
      ],
    );
  }
}
