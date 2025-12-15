import 'package:flutter/material.dart';
import 'colors.dart';

class AuthTextStyles {
  static TextStyle logoTitle(BuildContext context) {
    return Theme.of(context).textTheme.headlineLarge?.copyWith(
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: ThemeColors.onPrimaryColor,
        ) ??
        const TextStyle(
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: ThemeColors.onPrimaryColor,
        );
  }

  static TextStyle logoSubtitle(BuildContext context) {
    return Theme.of(context).textTheme.bodyLarge?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: ThemeColors.onPrimaryColor,
        ) ??
        const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.normal,
          color: ThemeColors.onPrimaryColor,
        );
  }

  static TextStyle menuButton(BuildContext context, {bool isActive = false}) {
    return Theme.of(context).textTheme.labelLarge?.copyWith(
          fontSize: isActive ? 22 : 16,
          color: ThemeColors.onPrimaryColor,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ) ??
        TextStyle(
          fontSize: isActive ? 22 : 16,
          color: ThemeColors.onPrimaryColor,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        );
  }

  static TextStyle formFieldHint(BuildContext context) {
    return TextStyle(
      fontSize: 16,
      color: ThemeColors.onPrimaryColor.withOpacity(0.7),
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle formFieldInput(BuildContext context) {
    return TextStyle(
      fontSize: 16,
      color: ThemeColors.onPrimaryColor,
      fontWeight: FontWeight.normal,
    );
  }

  static TextStyle buttonText(BuildContext context) {
    return Theme.of(context).textTheme.labelLarge?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          // color: ThemeColors.primaryColor,
          color: Colors.white,
        ) ??
        const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        );
  }

  static TextStyle errorText(BuildContext context) {
    return TextStyle(
      fontSize: 14,
      color: Colors.white,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle separatorText(BuildContext context) {
    return TextStyle(
      fontSize: 14,
      color: ThemeColors.onPrimaryColor.withOpacity(0.7),
      fontWeight: FontWeight.normal,
    );
  }
}
