import 'package:flutter/material.dart';
import 'package:hat_bazar/app/app_colors.dart';

class AppTheme {
  static ThemeData _lightThemeData = ThemeData(
    colorSchemeSeed: AppColors.themeColor,
    scaffoldBackgroundColor: Colors.white,
    progressIndicatorTheme: _progressThemeData()
  );
  static final ThemeData _darkThemeData = ThemeData(
      colorSchemeSeed: AppColors.themeColor,
    brightness: Brightness.dark,
    progressIndicatorTheme: _progressThemeData()
  );

  static ProgressIndicatorThemeData _progressThemeData(){
    return ProgressIndicatorThemeData(
      color: AppColors.themeColor
    );
  }

  static ThemeData get lightTheme => _lightThemeData;
  static ThemeData get darkTheme => _darkThemeData;
}