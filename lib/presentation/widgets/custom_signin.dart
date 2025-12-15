import 'package:flutter/material.dart';
import '../../presentation/theme/auth_constants.dart';
import '../../presentation/widgets/custom_textfield.dart';
import '../../presentation/widgets/custom_primary_button.dart';
import '../../presentation/widgets/custom_divider.dart';
import '../../core/utils/auth.dart';

Widget buildSignInForm(
  BuildContext context,
  TextEditingController emailController,
  TextEditingController passwordController,
  bool isLoading, {
  required Future<void> Function(String, String) onSignIn,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const SizedBox(height: 24),
      buildTextField(
        controller: emailController,
        hintText: AuthConstants.hintEmail,
        icon: Icons.email,
        keyboardType: TextInputType.emailAddress,
        context: context,
      ),
      const SizedBox(height: 32),
      buildTextField(
        controller: passwordController,
        hintText: AuthConstants.hintPassword,
        icon: Icons.lock,
        obscureText: true,
        context: context,
      ),
      const SizedBox(height: 48),
      buildPrimaryButton(
        label: AuthConstants.signInWithEmailButton,
        onPressed: isLoading 
          ? null 
          : () => onSignIn(emailController.text, passwordController.text),
        isLoading: isLoading,
        context: context,
      ),
      const SizedBox(height: 24),
      // buildDivider(context),
      // const SizedBox(height: 24),
    ],
  );
}
