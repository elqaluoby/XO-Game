import 'package:flutter/material.dart';

/// Centralized color palette for the XO Game simple colored theme.
abstract final class AppColors {
  // Backgrounds
  static const Color background = Color(0xFFF1F5F9); // Light cool slate
  static const Color surface = Colors.white;
  static const Color cellBackground = Color(0xFFF8FAFC);
  static const Color cellBorder = Color(0xFFE2E8F0);

  // Player X Colors (Vibrant Royal Blue)
  static const Color playerX = Color(0xFF2563EB);
  static const Color playerXLight = Color(0xFFDBEAFE);

  // Player O Colors (Vibrant Coral / Warm Red)
  static const Color playerO = Color(0xFFDC2626);
  static const Color playerOLight = Color(0xFFFEE2E2);

  // Neutral Accents & Status
  static const Color textPrimary = Color(0xFF0F172A); // Slate 900
  static const Color textSecondary = Color(0xFF64748B); // Slate 500
  static const Color draw = Color(0xFF8B5CF6); // Soft Purple for draws
  static const Color drawLight = Color(0xFFEDE9FE);
  static const Color divider = Color(0xFFE2E8F0);
}
