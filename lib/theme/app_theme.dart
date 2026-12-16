import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFFECE6F0);
  static const Color card = Color(0xFFF3EEF6);
  static const Color text = Color(0xFF3B2A4A);
  static const Color accent = Color(0xFF7B6A9B);
  static const Color blush = Color(0xFFDCC8CF);
  static const Color imageBox = Color(0xFFCDB9DC);
}

// Text styles. They are "static final" (not const) because GoogleFonts
// creates the font at runtime. Cormorant Garamond = headings, Jost = body.
class AppStyles {
  static final TextStyle headline1 = GoogleFonts.cormorantGaramond(
    fontSize: 38,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    color: AppColors.text,
  );
  static final TextStyle headline3 = GoogleFonts.cormorantGaramond(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.3,
    color: AppColors.text,
  );
  static final TextStyle body = GoogleFonts.jost(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    letterSpacing: 0.6,
    color: AppColors.accent,
  );
}
