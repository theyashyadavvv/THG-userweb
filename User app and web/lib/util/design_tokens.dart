import 'package:flutter/material.dart';

class DesignTokens {
  static const Color primary = Color(0xFF0A1A2F);
  static const Color primaryDark = Color(0xFF050D1A);
  static const Color secondary = Color(0xFF0D2747);
  static const Color accentAqua = Color(0xFF3AB9FF);
  static const Color glassWhite = Color(0x38FFFFFF);
  static const Color glassEdge = Color(0x73FFFFFF);
  static const LinearGradient gradientHero = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0A1A2F), Color(0xFF0D2747), Color(0xFF1A4D6F)]);
  static const LinearGradient gradientGlass = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0x26FFFFFF), Color(0x0DFFFFFF)]);
  static const BoxShadow shadowSoftBox = BoxShadow(color: Color(0x1F000000), offset: Offset(0, 6), blurRadius: 16);
  static const BoxShadow shadowMediumBox = BoxShadow(color: Color(0x33000000), offset: Offset(0, 12), blurRadius: 32);
  static const BoxShadow shadowAquaBox = BoxShadow(color: Color(0x733AB9FF), blurRadius: 24);
  static const double radiusCard = 24.0;
  static const double radiusCardLarge = 32.0;
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space48 = 48.0;
  static const Duration durationCardHover = Duration(milliseconds: 160);
  static const Curve easeSmooth = Cubic(0.25, 0.1, 0.25, 1);
  static const Curve easePop = Cubic(0.16, 1, 0.3, 1);
}
