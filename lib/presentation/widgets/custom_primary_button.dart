import 'package:flutter/material.dart';
import '../../presentation/theme/auth_text_styles.dart';
import '../../presentation/theme/auth_constants.dart';
import '../theme/colors.dart';

Widget buildPrimaryButton({
  required String label,
  required VoidCallback? onPressed,
  required bool isLoading,
  required BuildContext context,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: ThemeColors.onPrimaryColor,
      disabledBackgroundColor: ThemeColors.onPrimaryColor,
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25.0),
        side: const BorderSide(color: ThemeColors.primaryColor),
      ),
    ),
    child: isLoading
        ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          )
        : Text(label, style: AuthTextStyles.buttonText(context)),
  );
}
