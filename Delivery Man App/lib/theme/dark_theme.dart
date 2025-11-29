import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData dark = ThemeData(
  fontFamily: 'Open Sans',
  textTheme: GoogleFonts.openSansTextTheme(ThemeData.dark().textTheme).copyWith(
    titleLarge: GoogleFonts.openSans(fontWeight: FontWeight.bold),
    titleMedium: GoogleFonts.openSans(fontWeight: FontWeight.w600),
    bodyLarge: GoogleFonts.openSans(fontWeight: FontWeight.w600),
    bodyMedium: GoogleFonts.openSans(color: Colors.white70),
  ),
  primaryColor: const Color(0xFF26A6A6),
  secondaryHeaderColor: const Color(0xFF1E8A8A),
  disabledColor: const Color(0xffa2a7ad),
  brightness: Brightness.dark,
  hintColor: const Color(0xFFbebebe),
  cardColor: const Color(0xFF3D4B56),
  shadowColor: Colors.white.withValues(alpha: 0.03),
  textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: const Color(0xFF26A6A6))),
  colorScheme: ColorScheme.dark(primary: const Color(0xFF26A6A6), secondary: const Color(0xFF26A6A6))
      .copyWith(surface: const Color(0xFF191A26))
      .copyWith(error: const Color(0xFFdd3135)),
  popupMenuTheme: const PopupMenuThemeData(color: Color(0xFF29292D), surfaceTintColor: Color(0xFF29292D)),
  dialogTheme: const DialogThemeData(surfaceTintColor: Colors.white10),
  floatingActionButtonTheme: FloatingActionButtonThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(500))),
  bottomAppBarTheme: const BottomAppBarTheme(
    surfaceTintColor: Colors.black, height: 60,
  ),
  dividerTheme: const DividerThemeData(thickness: 0.5, color: Color(0xFFA0A4A8)),
  tabBarTheme: const TabBarThemeData(dividerColor: Colors.transparent),
);