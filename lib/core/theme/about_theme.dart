import 'package:flutter/material.dart';

/// About screen colors (parity with Android `AboutScreen`).
abstract class AboutTheme {
  AboutTheme._();

  static const Color background = Color(0xFFF3F5FA);
  static const Color pillBackground = Color(0xFFF8FAFF);
  static const Color pillBorder = Color(0xFFDCE3EE);
  static const Color pillText = Color(0xFF344054);
  static const Color headline = Color(0xFF0B1327);
  static const Color body = Color(0xFF4B5563);
  static const Color cardBorder = Color(0xFFDCE3EE);
  static const Color cardTitle = Color(0xFF111827);
  static const Color iconBackground = Color(0xFFE9EEFA);
  static const Color iconTint = Color(0xFF2D5BD1);
  static const Color footer = Color(0xFF667085);

  static const double horizontalPadding = 20;
  static const double verticalPadding = 14;
  static const double sectionSpacing = 16;
  static const double cardRadius = 18;
  static const double buttonRadius = 14;
}
