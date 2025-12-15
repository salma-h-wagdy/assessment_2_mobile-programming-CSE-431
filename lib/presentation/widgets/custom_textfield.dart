import 'package:flutter/material.dart';
import '../../presentation/theme/auth_text_styles.dart';

Widget buildTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    required BuildContext context,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      style: AuthTextStyles.formFieldInput(context),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AuthTextStyles.formFieldHint(context),
        prefixIcon: Icon(icon, color: Colors.black),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.black.withOpacity(0.5),
            width: 1.0,
          ),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.black,
            width: 2.0,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
      ),
    );
  }
