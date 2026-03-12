import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkGrey,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.black,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.robotoSlab(
          color: AppColors.white,
          fontSize: 29,
          fontWeight: FontWeight.bold,
          letterSpacing: 2,
        ),
      ),
      textTheme: TextTheme(
        // For Headlines Title and Details Title
        headlineLarge: GoogleFonts.robotoSlab(
          fontSize: 29,
          fontWeight: FontWeight.bold,
          color: AppColors.silver, // #f2f2f2
        ),
        // For Card Title and Details Source/Date
        headlineMedium: GoogleFonts.robotoSlab(
          fontSize: 20,
          fontWeight: FontWeight.normal,
          color: AppColors.silver, // #f2f2f2
        ),
        // For Card Source/Date (Bold 12sp)
        titleSmall: GoogleFonts.robotoSlab(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.mutedGrey, // #bababa
        ),
        // For Details Content
        bodyMedium: GoogleFonts.robotoSlab(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: AppColors.mutedGrey, // #bababa
        ),
      ),
    );
  }
}
