import 'package:flutter/material.dart';
import '../config/theme.dart';

class SizedBoxes {
  static const Widget h3 = SizedBox(height: 3);
  static const Widget h8 = SizedBox(height: 8);
  static const Widget h12 = SizedBox(height: 12.0);
  static const Widget h16 = SizedBox(height: 16);
  static const Widget h24 = SizedBox(height: 24);
  static const Widget h32 = SizedBox(height: 32);

  static const Widget w8 = SizedBox(width: 8);
  static const Widget w16 = SizedBox(width: 16);
  static const Widget w24 = SizedBox(width: 24);
}

class AppSpacing {
  static const EdgeInsets p8 = EdgeInsets.all(8);
  static const EdgeInsets p16 = EdgeInsets.all(16);
  static const EdgeInsets p24 = EdgeInsets.all(24);

  static const EdgeInsets h16 = EdgeInsets.symmetric(horizontal: 16);
  static const EdgeInsets v16 = EdgeInsets.symmetric(vertical: 16);
}

extension CustomColor on Color {
  Color darken([double amount = .1]) {
    assert(amount >= 0 && amount <= 1);
    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return hslDark.toColor();
  }
}

class Decorations {
  static BoxDecoration cardDecoration = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 8,
        offset: const Offset(0, 2),
      ),
    ],
  );

  static BoxDecoration imageDecoration = BoxDecoration(
    borderRadius: BorderRadius.circular(8),
    color: AppTheme.backgroundColor,
  );

  static BoxDecoration buttonDecoration = BoxDecoration(
    color: AppTheme.primaryColor,
    borderRadius: BorderRadius.circular(8),
  );
}
