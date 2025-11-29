import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData light = ThemeData(
  fontFamily: 'Open Sans',
  textTheme: GoogleFonts.openSansTextTheme().copyWith(
    titleLarge: GoogleFonts.openSans(fontWeight: FontWeight.bold),
    titleMedium: GoogleFonts.openSans(fontWeight: FontWeight.w600),
    bodyLarge: GoogleFonts.openSans(fontWeight: FontWeight.w600),
    bodyMedium: GoogleFonts.openSans(),
  ),
  primaryColor: const Color(0xFF26A6A6),
  secondaryHeaderColor: const Color(0xFF26A6A6),
  disabledColor: const Color(0xFF9F9F9F),
  brightness: Brightness.light,
  hintColor: const Color(0xFF9F9F9F),
  cardColor: Colors.white,
  shadowColor: Colors.black.withValues(alpha: 0.03),
  textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: const Color(0xFF26A6A6))),
  colorScheme: ColorScheme.light(primary: const Color(0xFF26A6A6), secondary: const Color(0xFF26A6A6))
      .copyWith(surface: const Color(0xFFFCFCFC))
      .copyWith(error: const Color(0xFFE84D4F)),
  popupMenuTheme: const PopupMenuThemeData(color: Colors.white, surfaceTintColor: Colors.white),
  dialogTheme: const DialogThemeData(surfaceTintColor: Colors.white),
  floatingActionButtonTheme: FloatingActionButtonThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(500))),
  bottomAppBarTheme: const BottomAppBarTheme(
    surfaceTintColor: Colors.white, height: 60,
  ),
  dividerTheme: const DividerThemeData(thickness: 0.2, color: Color(0xFFA0A4A8)),
  tabBarTheme: const TabBarThemeData(dividerColor: Colors.transparent),
);