import 'package:flutter/material.dart';
import 'package:first/utils/constant/colors.dart';
import 'package:first/utils/theme/custom_themes/text_theme.dart';

import 'package:first/utils/theme/custom_themes/appbar_theme.dart';
import 'package:first/utils/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:first/utils/theme/custom_themes/checkbox_theme.dart';
import 'package:first/utils/theme/custom_themes/chip_theme.dart';
import 'package:first/utils/theme/custom_themes/elevated_button_theme.dart';
import 'package:first/utils/theme/custom_themes/outlined_button_them.dart';
import 'package:first/utils/theme/custom_themes/text_field_theme.dart';
import 'package:first/utils/theme/custom_themes/card_theme.dart';
import 'package:first/utils/theme/custom_themes/floating_action_button_theme.dart';
import 'package:first/utils/theme/custom_themes/snackbar_theme.dart';
import 'package:first/utils/theme/custom_themes/progress_indicator_theme.dart';

class TAppTheme {
  TAppTheme._();
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    disabledColor: TColors.gray,
    brightness: Brightness.light,
    primaryColor: TColors.primary,
    textTheme: TTextTheme.lightTextTheme,
    chipTheme: TChipTheme.lightChipTheme,
    scaffoldBackgroundColor: TColors.white,
    appBarTheme: TAppBarTheme.lightAppBarTheme,
    checkboxTheme: TCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: TElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFieldTheme.lightInputDecorationTheme,
    cardTheme: TCardTheme.lightCardTheme,
    floatingActionButtonTheme:
        TFloatingActionButtonTheme.lightFloatingActionButtonTheme,
    snackBarTheme: TSnackBarTheme.lightSnackBarTheme,
    progressIndicatorTheme: TProgressIndicatorTheme.lightProgressIndicatorTheme,
    colorScheme: ColorScheme.light(
      primary: TColors.primary,
      secondary: TColors.secondary,
      surface: TColors.white,
      onSurface: TColors.black,
      error: TColors.error,
      onError: TColors.white,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    disabledColor: TColors.darkGray,
    brightness: Brightness.dark,
    primaryColor: TColors.primaryLight,
    scaffoldBackgroundColor: TColors.darkBackground,
    textTheme: TTextTheme.darkTextTheme,
    chipTheme: TChipTheme.darkChipTheme,
    appBarTheme: TAppBarTheme.darkAppBarTheme,
    checkboxTheme: TCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: TBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: TElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: TTextFormFieldTheme.darkInputDecorationTheme,
    cardTheme: TCardTheme.darkCardTheme,
    floatingActionButtonTheme:
        TFloatingActionButtonTheme.darkFloatingActionButtonTheme,
    snackBarTheme: TSnackBarTheme.darkSnackBarTheme,
    progressIndicatorTheme: TProgressIndicatorTheme.darkProgressIndicatorTheme,
    colorScheme: ColorScheme.dark(
      primary: TColors.primaryLight,
      secondary: TColors.secondaryDark,
      surface: TColors.darkBackground,
      onSurface: TColors.white,
      error: TColors.error,
      onError: TColors.white,
    ),
    dividerTheme: DividerThemeData(
      color: TColors.white,
      thickness: 1,
      space: 16,
    ),
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
  );

}
