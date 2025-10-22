import 'package:flutter/material.dart';
import 'package:scode_test_app/commons/widgets/k_text.dart';
import 'package:scode_test_app/core/constants/app_color_constants.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: KText(
          text: "notification",
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColorConstants.blackColor,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
