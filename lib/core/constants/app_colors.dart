import 'package:flutter/material.dart';

class AppColors {
  // Primary – Indigo
  static const primary = Color(0xFF6366F1);
  static const primaryDark = Color(0xFF4F46E5);
  static const primaryLight = Color(0xFF1E1B4B);  // dark indigo tint

  // Accent – Orange
  static const orange = Color(0xFFF97316);
  static const orangeLight = Color(0xFF2A1200);   // dark orange tint

  // Status
  static const live = Color(0xFFEF4444);
  static const liveLight = Color(0xFF2D0F0F);     // dark red tint
  static const success = Color(0xFF10B981);
  static const successLight = Color(0xFF0A2420);  // dark green tint

  // Neutral – Dark theme
  static const bg = Color(0xFF0F172A);            // slate-900
  static const surface = Color(0xFF1E293B);        // slate-800
  static const surfaceHigh = Color(0xFF263347);    // slightly elevated
  static const border = Color(0xFF2D3F55);
  static const textPrimary = Color(0xFFE2E8F0);   // slate-200
  static const textSecondary = Color(0xFF94A3B8); // slate-400
  static const textTertiary = Color(0xFF64748B);  // slate-500

  // Gradient
  static const gradientPrimary = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const gradientOrange = LinearGradient(
    colors: [Color(0xFFF97316), Color(0xFFFB923C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const gradientDark = LinearGradient(
    colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
