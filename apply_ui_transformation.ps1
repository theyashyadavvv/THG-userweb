# UI Transformation Script - Premium Water-Tech Brand
# This script applies all UI transformations to the Flutter app

Write-Host "Starting UI Transformation..." -ForegroundColor Cyan

# Navigate to project directory
Set-Location "d:\github-thg\THG-test\User app and web"

# Create design_tokens.dart
Write-Host "Creating design_tokens.dart..." -ForegroundColor Yellow
$designTokensContent = @'
import 'package:flutter/material.dart';

class DesignTokens {
  // COLOR TOKENS
  static const Color primary = Color(0xFF0A1A2F);
  static const Color primaryDark = Color(0xFF050D1A);
  static const Color secondary = Color(0xFF0D2747);
  static const Color accentAqua = Color(0xFF3AB9FF);
  static const Color accentSoft = Color(0xFF7DD3FC);
  static const Color glassWhite = Color(0x38FFFFFF);
  static const Color glassEdge = Color(0x73FFFFFF);
  static const Color shadowColor = Color(0x33000000);
  static const Color shadowSoft = Color(0x1F000000);
  static const Color borderLight = Color(0x26FFFFFF);

  // GRADIENT TOKENS
  static const LinearGradient gradientHero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A1A2F), Color(0xFF0D2747), Color(0xFF1A4D6F)],
  );

  static const LinearGradient gradientAquaGlow = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x003AB9FF), Color(0x733AB9FF)],
  );

  static const LinearGradient gradientGlass = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x26FFFFFF), Color(0x0DFFFFFF)],
  );

  // SHADOW TOKENS
  static const BoxShadow shadowSoftBox = BoxShadow(
    color: Color(0x1F000000),
    offset: Offset(0, 6),
    blurRadius: 16,
    spreadRadius: 0,
  );

  static const BoxShadow shadowMediumBox = BoxShadow(
    color: Color(0x33000000),
    offset: Offset(0, 12),
    blurRadius: 32,
    spreadRadius: 0,
  );

  static const BoxShadow shadowHeavyBox = BoxShadow(
    color: Color(0x4D000000),
    offset: Offset(0, 20),
    blurRadius: 48,
    spreadRadius: 0,
  );

  static const BoxShadow shadowAquaBox = BoxShadow(
    color: Color(0x733AB9FF),
    offset: Offset(0, 0),
    blurRadius: 24,
    spreadRadius: 0,
  );

  // RADIUS TOKENS
  static const double radiusCard = 24.0;
  static const double radiusCardLarge = 32.0;
  static const double radiusPill = 999.0;

  // SPACING SCALE
  static const double space2 = 2.0;
  static const double space4 = 4.0;
  static const double space8 = 8.0;
  static const double space12 = 12.0;
  static const double space16 = 16.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space32 = 32.0;
  static const double space48 = 48.0;
  static const double space64 = 64.0;
  static const double space96 = 96.0;

  // ANIMATION DURATIONS
  static const Duration durationCardHover = Duration(milliseconds: 160);
  static const Duration durationHeroIntro = Duration(milliseconds: 1200);
  static const Duration durationSectionFade = Duration(milliseconds: 900);
  static const Duration durationButtonPress = Duration(milliseconds: 120);

  // EASING CURVES
  static const Curve easeSmooth = Cubic(0.25, 0.1, 0.25, 1);
  static const Curve easeFluid = Cubic(0.4, 0.0, 0.2, 1);
  static const Curve easePop = Cubic(0.16, 1, 0.3, 1);
}
'@
New-Item -Path "lib\util\design_tokens.dart" -ItemType File -Force | Out-Null
Set-Content -Path "lib\util\design_tokens.dart" -Value $designTokensContent -Encoding UTF8

# Create hover_builder.dart
Write-Host "Creating hover_builder.dart..." -ForegroundColor Yellow
$hoverBuilderContent = @'
import 'package:flutter/material.dart';

class HoverBuilder extends StatefulWidget {
  final Widget Function(bool isHovered) builder;
  const HoverBuilder({super.key, required this.builder});

  @override
  State<HoverBuilder> createState() => _HoverBuilderState();
}

class _HoverBuilderState extends State<HoverBuilder> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: widget.builder(_isHovered),
    );
  }
}
'@
New-Item -Path "lib\common\widgets\hover_builder.dart" -ItemType File -Force | Out-Null
Set-Content -Path "lib\common\widgets\hover_builder.dart" -Value $hoverBuilderContent -Encoding UTF8

Write-Host "UI Transformation files created successfully!" -ForegroundColor Green
Write-Host "Now run: flutter pub get" -ForegroundColor Cyan
Write-Host "Then run: flutter run" -ForegroundColor Cyan
'@
Set-Content -Path "d:\github-thg\THG-test\apply_ui_transformation.ps1" -Value $CodeContent -Encoding UTF8
