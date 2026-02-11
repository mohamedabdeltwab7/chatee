import 'package:flutter/material.dart';

import '../../../../core/constants/colors_manager.dart';

class AuthStatesHelper {
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> customToast({
    required String message,
    required BuildContext context,
    required Color color,
  }) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        margin: EdgeInsets.all(8),
        duration: Duration(seconds: 3),
        content: Text(
          message,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  static Future<dynamic> loading(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return const Center(
          child: CircularProgressIndicator(color: ColorsManager.darkGreen),
        );
      },
    );
  }
}
