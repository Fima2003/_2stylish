import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(0xFFFFFFFF);
  static const Color accent = Color(0xFFF83758);
  static const Color black = Color(0xFF000000);
  static const Color gray = Color(0xFFA8A8A9);
  static const Color foundationGray = Color(0xFF575757);
  static const Color lightGray = Color(0xFFF3F3F3);
  static const Color background = Color(0xFFFFFFFF);
  static const Color pTestCompleted = Color(0xFFDDDDDD);
  static const Color indicator = Color(0xFF17223B);
}

class AppTextStyles {
  static TextStyle get p0 => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    color: AppColors.gray,
    letterSpacing: 0,
  );
  static TextStyle get p => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.normal,
    color: AppColors.gray,
    letterSpacing: 2,
  );
  static TextStyle get pSemiBold => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    color: AppColors.pTestCompleted,
    height: 24 / 14,
    letterSpacing: 2,
  );
  static TextStyle get href => GoogleFonts.montserrat(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    color: AppColors.accent,
    decoration: TextDecoration.underline,
    decorationColor: AppColors.accent,
  );

  static TextStyle get hrefBig => GoogleFonts.montserrat(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    color: AppColors.accent,
  );

  static TextStyle get button => GoogleFonts.montserrat(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    color: AppColors.primary,
    letterSpacing: 1,
  );
  static TextStyle get h1 => GoogleFonts.montserrat(
    fontSize: 36,
    fontWeight: FontWeight.w700,
    fontStyle: FontStyle.normal,
    color: AppColors.black,
  );
  static TextStyle get h2 => GoogleFonts.montserrat(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    fontStyle: FontStyle.normal,
    color: AppColors.primary,
  );
  static TextStyle get h3 => GoogleFonts.montserrat(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.normal,
    color: AppColors.primary,
  );
}
