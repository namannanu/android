import 'package:flutter/material.dart';

class TColors {
  TColors._(); // Prevent instantiation

  // Primary Colors (Minimalist Dark Teal)
  static const Color primary = Color(0xFF004354);
  static const Color primaryLight = Color(0xFF336B7A);
  static const Color primaryDark = Color(0xFF002A34);
  static const Color clay = Color(0xFF004354);
  static const Color lightclay = Color(0xFFE8F4F6);

  // Secondary Colors (Clean White and Light Grays)
  static const Color secondary = Color(0xFFF8F9FA);
  static const Color secondaryLight = Color(0xFFFFFFFF);
  static const Color secondaryDark = Color(0xFFE9ECEF);

  // Accent Colors (Subtle Teal Variants)
  static const Color accent = Color(0xFF006A7A);
  static const Color accentLight = Color(0xFF4A9BAA);
  static const Color accentDark = Color(0xFF003A44);

  // Text Colors (Dark Teal on White Theme)
  static const Color textPrimary = Color(0xFF004354);
  static const Color textSecondary = Color(0xFF6C7B7F);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Background Colors (Clean White/Light)
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color darkBackground = Color(0xFF004354);

  // Surface Colors
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF004354);

  // Border Colors (Subtle)
  static const Color border = Color(0xFFE8F4F6);

  // Error Colors (Minimalist Red)
  static const Color error = Color(0xFFDC3545);
  static const Color errorLight = Color(0xFFFF6B7A);
  static const Color errorDark = Color(0xFFB02A37);

  // Success & Warning (Minimalist)
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFF9500);
  static const Color info = Color(0xFF004354);

  // Neutral/Gray Scale (Minimalist)
  static const Color gray = Color(0xFF9CADB2);
  static const Color lightGray = Color(0xFFF8F9FA);
  static const Color darkGray = Color(0xFF6C7B7F);
  static const Color lightblack = Color(0xFF004354);

  //gradiant (Minimalist Teal Gradient)
  static const Gradient linearGradientclay = LinearGradient(
    colors: [Color(0xFF004354), Color(0xFF006A7A)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const Color black = Color(0xFF004354);

  static const Color white = Color(0xFFFFFFFF);
}
