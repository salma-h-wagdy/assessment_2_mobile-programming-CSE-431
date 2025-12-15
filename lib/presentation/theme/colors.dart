import 'package:flutter/material.dart';

class ThemeColors {
static const Color primaryColor = Color(0xFF6FCD9E); 
static const Color secondaryColor = Color(0xFFA76D60);
static const Color surfaceColor = Color(0xFFEEEEEE);
static const Color errorColor = Color.fromRGBO(229, 88, 88, 1); 
static const Color onPrimaryColor = Color(0xFF2B303A);
static const Color onSecondaryColor = Color(0xFFFFFFFF);
static const Color onSurfaceColor = Color(0xFF000000);
static const Color onErrorColor = Color(0xFFFFFFFF);
static const Color primaryContainer = Color.fromARGB(223, 137, 244, 167);

}
final ColorScheme theme = ColorScheme(
  primary: ThemeColors.primaryColor,
  secondary: ThemeColors.secondaryColor,
  surface: ThemeColors.surfaceColor,
  error: ThemeColors.errorColor,
  onPrimary: ThemeColors.onPrimaryColor,
  onSecondary: ThemeColors.onSecondaryColor,
  onSurface: ThemeColors.onSurfaceColor,
  onError: ThemeColors.onErrorColor,
  brightness: Brightness.light,
  primaryContainer: ThemeColors.primaryContainer,

  
);
