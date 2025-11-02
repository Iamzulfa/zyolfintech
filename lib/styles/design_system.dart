
import 'package:flutter/material.dart';

class DesignSystem {
  // Colors (from TP_ALL_IN_ONE)
  static const Color primary = Color(0xFF6C3EF0);
  static const Color primaryDark = Color(0xFF4C1D95);
  static const Color primarySoft = Color(0xFFE9D5FF);
  static const Color bg = Color(0xFFF9FAFB);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE5E7EB);
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted = Color(0xFF9CA3AF);
  static const Color success = Color(0xFF16A34A);
  static const Color danger = Color(0xFFDC2626);
  static const Color warning = Color(0xFFF59E0B);

  // Spacing
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double x2l = 24.0;
  static const double x3l = 32.0;

  // Radius
  static const double rSm = 8.0;
  static const double rMd = 12.0;
  static const double rLg = 16.0;
  static const double rXl = 20.0;
  static const double rFull = 999.0;

  // Typography (sizes + weights per doc)
  static const TextStyle h1 = TextStyle(fontSize: 28, height: 36/28, fontWeight: FontWeight.w700, color: textPrimary);
  static const TextStyle h2 = TextStyle(fontSize: 20, height: 26/20, fontWeight: FontWeight.w600, color: textPrimary);
  static const TextStyle subtitle1 = TextStyle(fontSize: 16, height: 22/16, fontWeight: FontWeight.w600, color: textPrimary);
  static const TextStyle body1 = TextStyle(fontSize: 15, height: 21/15, fontWeight: FontWeight.w500, color: textPrimary);
  static const TextStyle body2 = TextStyle(fontSize: 14, height: 20/14, fontWeight: FontWeight.w400, color: textSecondary);
  static const TextStyle caption = TextStyle(fontSize: 13, height: 18/13, fontWeight: FontWeight.w400, color: textMuted);
  static const TextStyle label = TextStyle(fontSize: 14, height: 18/14, fontWeight: FontWeight.w600, color: textPrimary);
  static const TextStyle statusSuccess = TextStyle(fontSize: 13, height: 18/13, fontWeight: FontWeight.w500, color: success);
}
