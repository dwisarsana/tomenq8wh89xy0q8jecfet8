import 'package:flutter/material.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';

class ToastBridge {
  static void show(BuildContext context, String message, {bool isError = false}) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TomeTextStyles.bodyMedium.copyWith(color: Colors.white),
      ),
      backgroundColor: isError ? TomeColors.errorRed : TomeColors.glassWhiteMedium,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      elevation: 0,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
