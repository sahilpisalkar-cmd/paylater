import 'package:flutter/material.dart';

class AppColors {
  // Brand Purples
  static const Color primary = Color(0xFF6C2BD9); // Royal Brand Purple
  static const Color primaryLight = Color(0xFF8B5CF6);
  static const Color primaryDark = Color(0xFF4C1D95);
  static const Color primaryContainer = Color(0xFFF3E8FF);
  static const Color onPrimaryContainer = Color(0xFF3B0764);

  // Backgrounds & Surfaces (Light)
  static const Color backgroundLight = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF8FAFC);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE2E8F0);

  // Backgrounds & Surfaces (Dark)
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color cardDark = Color(0xFF1E293B);
  static const Color borderDark = Color(0xFF334155);

  // Typography
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textMutedLight = Color(0xFF94A3B8);

  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textMutedDark = Color(0xFF64748B);

  // Status Colors
  static const Color success = Color(0xFF10B981); // Mint Green
  static const Color successBg = Color(0xFFD1FAE5);
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color warningBg = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFEF4444); // Crimson
  static const Color errorBg = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF0EA5E9); // Electric Blue
  static const Color infoBg = Color(0xFFE0F2FE);

  // Virtual Card Gradients
  static const List<Color> cardGradient = [
    Color(0xFF7C3AED),
    Color(0xFF6366F1),
    Color(0xFF3B82F6),
  ];

  static const List<Color> heroGradient = [
    Color(0xFF6C2BD9),
    Color(0xFF4F46E5),
  ];
}
