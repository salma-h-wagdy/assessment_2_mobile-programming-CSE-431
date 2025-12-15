import 'package:flutter/material.dart';
import '../../presentation/theme/auth_constants.dart';
import '../../presentation/theme/auth_text_styles.dart';

 Widget buildDivider(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: Colors.white,
            thickness: 1,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            AuthConstants.orSeparator,
            style: AuthTextStyles.separatorText(context),
          ),
        ),
        Expanded(
          child: Divider(
            color: Colors.white,
            thickness: 1,
          ),
        ),
      ],
    );
  }