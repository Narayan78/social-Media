import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  // H1 Styles (Font Size: 32px | Line Height: 40px)
  static final TextStyle h1Bold = GoogleFonts.roboto(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 40 / 32,
  );

  static final TextStyle h1Medium = h1Bold.copyWith(
    fontWeight: FontWeight.w500,
  );
  static final TextStyle h1Regular = h1Bold.copyWith(
    fontWeight: FontWeight.w400,
  );
  static final TextStyle h1ItalicBold = h1Bold.copyWith(
    fontStyle: FontStyle.italic,
  );
  static final TextStyle h1ItalicRegular = h1Regular.copyWith(
    fontStyle: FontStyle.italic,
  );

  // H2 Styles (Font Size: 24px | Line Height: 30px)
  static final TextStyle h2Bold = GoogleFonts.roboto(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 30 / 24,
  );

  static final TextStyle h2Medium = h2Bold.copyWith(
    fontWeight: FontWeight.w500,
  );
  static final TextStyle h2Regular = h2Bold.copyWith(
    fontWeight: FontWeight.w400,
  );
  static final TextStyle h2ItalicBold = h2Bold.copyWith(
    fontStyle: FontStyle.italic,
  );

  // H3 Styles (Font Size: 16px | Line Height: 24px)
  static final TextStyle h3Bold = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    height: 24 / 16,
  );

  static final TextStyle h3Medium = h3Bold.copyWith(
    fontWeight: FontWeight.w500,
  );
  static final TextStyle h3Regular = GoogleFonts.roboto(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
  );

  static final TextStyle h3ItalicBold = h3Bold.copyWith(
    fontStyle: FontStyle.italic,
  );
  static final TextStyle h3ItalicRegular = h3Regular.copyWith(
    fontStyle: FontStyle.italic,
  );

  // H4 Styles (Font Size: 14px | Line Height: 21px)
  static final TextStyle h4Bold = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 21 / 14,
  );

  static final TextStyle h4Medium = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 21 / 14,
  );
  // h4Bold.copyWith(fontWeight: FontWeight.w500);
  static final TextStyle h4Regular = GoogleFonts.roboto(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 21 / 14,
  );

  static final TextStyle h4ItalicBold = h4Bold.copyWith(
    fontStyle: FontStyle.italic,
  );
  static final TextStyle h4ItalicRegular = h4Regular.copyWith(
    fontStyle: FontStyle.italic,
  );

  // Body Styles (Font Size: 12px | Line Height: 18px)
  static final TextStyle bodyBold = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    height: 18 / 12,
  );

  static final TextStyle bodyMedium = bodyBold.copyWith(
    fontWeight: FontWeight.w500,
  );
  static final TextStyle bodyRegular = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
  );
  static final TextStyle bodyItalicBold = bodyBold.copyWith(
    fontStyle: FontStyle.italic,
  );
  static final TextStyle bodyItalicRegular = bodyRegular.copyWith(
    fontStyle: FontStyle.italic,
  );

  // Label Styles (Font Size: 12px | Line Height: 18px)
  static final TextStyle labelBold = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    height: 18 / 12,
  );

  static final TextStyle labelMedium = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 18 / 12,
  );
  static final TextStyle labelRegular = GoogleFonts.roboto(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 18 / 12,
  );

  static final TextStyle labelItalicBold = labelBold.copyWith(
    fontStyle: FontStyle.italic,
  );
  static final TextStyle labelItalicRegular = labelRegular.copyWith(
    fontStyle: FontStyle.italic,
  );
}
