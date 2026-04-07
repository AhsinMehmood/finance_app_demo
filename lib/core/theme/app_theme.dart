import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const bgColor = Color.fromARGB(255, 226, 237, 250);

class AppTheme {
  static const Color primaryColor = Color(0xFFFFE02D); // Premium Yellow/Gold
  static const Color backgroundColor = Color(
    0xFFF9F9F9,
  ); // Light Bone/Off-white
  static const Color accentColor = Color(
    0xFF1E1E1E,
  ); // Deep Charcoal for text/icons

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,

      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      textTheme: GoogleFonts.outfitTextTheme().copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: accentColor,
          letterSpacing: -0.5,
          height: 1.1,
        ),
        bodyLarge: GoogleFonts.outfit(fontSize: 18, color: accentColor),
      ),
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: accentColor,
        background: backgroundColor,
        surface: Colors.white,
      ),
    );
  }

  // Keeping darkTheme for future use if needed, but centering on lightTheme now
  static ThemeData get darkTheme => lightTheme; // For now, sync both
}
