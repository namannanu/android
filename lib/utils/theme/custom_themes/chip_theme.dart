import 'package:flutter/material.dart';

class TChipTheme {
  TChipTheme._();

  static ChipThemeData lightChipTheme = const ChipThemeData(
    disabledColor: Color(0xFFE8F4F6),
    labelStyle: TextStyle(color: Color(0xFF004354)),
    selectedColor: Color(0xFF004354),
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: Colors.white,
  );

  static ChipThemeData darkChipTheme = const ChipThemeData(
    disabledColor: Color(0xFF6C7B7F),
    labelStyle: TextStyle(color: Colors.white),
    selectedColor: Colors.white,
    padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 12),
    checkmarkColor: Color(0xFF004354),
  );
}
