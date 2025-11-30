import 'package:flutter/material.dart';
import 'package:sixam_mart/util/app_constants.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData dark = ThemeData(
  fontFamily: AppConstants.fontFamily,
  primaryColor: const Color(0xFF00BCD4),
  secondaryHeaderColor: const Color(0xFF009f8f),
  disabledColor: const Color(0xffa2a7ad),
  brightness: Brightness.dark,
  hintColor: const Color(0xFFbebebe),
  cardColor: Colors.black,
  textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: const Color(0xFF00BCD4))),
  colorScheme: const ColorScheme.dark(primary: Color(0xFF00BCD4), secondary: Color(0xFF00BCD4)).copyWith(surface: const Color(0xFF1E1E24)).copyWith(error: const Color(0xFFdd3135)),
  popupMenuTheme: const PopupMenuThemeData(color: Color(0xFF29292D), surfaceTintColor: Color(0xFF29292D)),
  dialogTheme: const DialogThemeData(surfaceTintColor: Colors.white10),
  floatingActionButtonTheme: FloatingActionButtonThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(500))),
  bottomAppBarTheme: const BottomAppBarThemeData(
    surfaceTintColor: Colors.black, height: 60,
    padding: EdgeInsets.symmetric(vertical: 5),
  ),
  dividerTheme: const DividerThemeData(thickness: 0.2, color: Color(0xFFA0A4A8)),
  textTheme: GoogleFonts.openSansTextTheme(
    const TextTheme(
      labelLarge: TextStyle(color: Color(0xFF00BCD4)),
    ),
  ),
);
