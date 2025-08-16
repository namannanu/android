import 'package:flutter/material.dart';

class TSnackBarTheme {
  TSnackBarTheme._();

  static SnackBarThemeData lightSnackBarTheme = SnackBarThemeData(
    backgroundColor: const Color(0xFF004354),
    contentTextStyle: const TextStyle(
      color: Colors.white,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    actionTextColor: Colors.white,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    elevation: 6,
  );

  static SnackBarThemeData darkSnackBarTheme = SnackBarThemeData(
    backgroundColor: Colors.white,
    contentTextStyle: const TextStyle(
      color: Color(0xFF004354),
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    actionTextColor: const Color(0xFF004354),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    elevation: 6,
  );
}
