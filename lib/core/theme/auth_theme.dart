import 'package:flutter/material.dart';

/// Auth screen colors (parity with Android `AuthColors`).
abstract class AuthTheme {
  AuthTheme._();

  static const Color brand = Color(0xFF1E459B);
  static const Color tabBackground = Color(0xFFEAEFF6);
  static const Color border = Color(0xFFD9E0EB);
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color success = Color(0xFF1A7F37);
  static const Color salarySectionBackground = Color(0xFFF7F9FC);
  static const Color aboutCardBackground = Color(0xFFF8FAFF);
  static const Color aboutCardBorder = Color(0xFFDCE3EE);

  static const double screenPadding = 20;
  static const double sectionSpacing = 16;
  static const double fieldSpacing = 14;
  static const double fieldRadius = 14;
  static const double tabRadius = 16;
  static const double buttonRadius = 14;
}
