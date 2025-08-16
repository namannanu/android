import 'package:flutter/material.dart';

class TCardTheme {
  TCardTheme._();

  static CardThemeData lightCardTheme = CardThemeData(
    color: Colors.white,
    shadowColor: const Color(0xFF004354),
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: Color(0xFFE8F4F6), width: 1),
    ),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  );

  static CardThemeData darkCardTheme = CardThemeData(
    color: const Color(0xFF006A7A),
    shadowColor: Colors.black,
    elevation: 4,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(color: Colors.white, width: 1),
    ),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  );
}
