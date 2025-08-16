import 'package:flutter/material.dart';

class TProgressIndicatorTheme {
  TProgressIndicatorTheme._();

  static ProgressIndicatorThemeData lightProgressIndicatorTheme =
      const ProgressIndicatorThemeData(
        color: Color(0xFF004354),
        linearTrackColor: Color(0xFFE8F4F6),
        circularTrackColor: Color(0xFFE8F4F6),
        refreshBackgroundColor: Colors.white,
      );

  static ProgressIndicatorThemeData darkProgressIndicatorTheme =
      ProgressIndicatorThemeData(
        color: Colors.white,
        linearTrackColor: Colors.white,
        circularTrackColor: Colors.white,
        refreshBackgroundColor: const Color(0xFF004354),
      );
}
