import 'package:flutter/material.dart';
import '../../presentation/theme/auth_constants.dart';
import '../../presentation/theme/auth_text_styles.dart';
// import 'package:flutter';


Widget buildMenuButtons(
  BuildContext context,
  bool isSignInActive, {
  required VoidCallback onSignInPressed,
  required VoidCallback onSignUpPressed,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton(
          onPressed: isSignInActive ? null : onSignInPressed,
          child: Text(
            AuthConstants.signInMenuButton,
            style: AuthTextStyles.menuButton(
              context,
              isActive: isSignInActive,
            ),
          ),
        ),
        TextButton(
          onPressed: !isSignInActive ? null : onSignUpPressed,
          child: Text(
            AuthConstants.signUpMenuButton,
            style: AuthTextStyles.menuButton(
              context,
              isActive: !isSignInActive,
            ),
          ),
        ),
      ],
    ),
  );
}
