import 'package:flutter/material.dart';
import '../../presentation/theme/auth_constants.dart';
import '../../presentation/widgets/custom_textfield.dart';
import '../../presentation/widgets/custom_primary_button.dart';
import '../../presentation/widgets/custom_textfield.dart';
import '../../core/utils/auth.dart';

Widget buildSignUpForm(
  BuildContext context,
  TextEditingController emailController,
  TextEditingController passwordController,
  TextEditingController confirmPasswordController,
  bool isLoading, {
  required Future<void> Function(String, String, String) onSignUp,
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
      const SizedBox(height: 32),
      buildTextField(
        controller: confirmPasswordController,
        hintText: AuthConstants.hintConfirmPassword,
        icon: Icons.lock,
        obscureText: true,
        context: context,
      ),
      const SizedBox(height: 48),
      buildPrimaryButton(
        label: AuthConstants.signUpButton,
        onPressed: isLoading
            ? null
            : () => onSignUp(
                emailController.text,
                passwordController.text,
                confirmPasswordController.text,
              ),
        isLoading: isLoading,
        context: context,
      ),
    ],
  );
}

