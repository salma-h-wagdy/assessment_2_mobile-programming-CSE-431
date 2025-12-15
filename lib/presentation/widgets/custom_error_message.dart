import 'package:flutter/material.dart';
import '../../presentation/theme/auth_text_styles.dart';

Widget buildErrorMessage(
  BuildContext context,
  String errorMessage,
  VoidCallback onClose,
) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.red,
      border: Border.all(color: Colors.red),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Row(
      children: [
        const Icon(Icons.error_outline, color: Colors.red),
        const SizedBox(width: 12),
        Expanded(
          child: Text(errorMessage, style: AuthTextStyles.errorText(context)),
        ),
        GestureDetector(
          onTap: onClose,
          child: const Icon(Icons.close, color: Colors.red),
        ),
      ],
    ),
  );
}
