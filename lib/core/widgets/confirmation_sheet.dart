import 'package:flutter/material.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';
import 'primary_cta_button.dart';
import 'secondary_ghost_button.dart';

class ConfirmationSheet extends StatelessWidget {
  final String title;
  final String message;
  final String confirmLabel;
  final VoidCallback onConfirm;
  final bool isDestructive;

  const ConfirmationSheet({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.onConfirm,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: TomeColors.midnightGraphiteDeep,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 24),
          Text(title, style: TomeTextStyles.headline),
          const SizedBox(height: 12),
          Text(message, style: TomeTextStyles.bodyMedium, textAlign: TextAlign.center),
          const SizedBox(height: 32),
          PrimaryCTAButton(
            label: confirmLabel,
            onPressed: () {
              Navigator.pop(context);
              onConfirm();
            },
          ), // TODO: Style for destructive
          const SizedBox(height: 12),
          SecondaryGhostButton(label: "Cancel", onPressed: () => Navigator.pop(context)),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
