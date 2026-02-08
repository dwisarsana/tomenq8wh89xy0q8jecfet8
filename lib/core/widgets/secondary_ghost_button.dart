import 'package:flutter/material.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';
import '../theme/tome_radius.dart';

class SecondaryGhostButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isDestructive;

  const SecondaryGhostButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        border: Border.all(
          color: isDestructive ? TomeColors.errorRed.withValues(alpha: 0.5) : TomeColors.separator,
        ),
        borderRadius: TomeRadius.large,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: TomeRadius.large,
          child: Center(
            child: Text(
              label,
              style: TomeTextStyles.button.copyWith(
                color: isDestructive ? TomeColors.errorRed : TomeColors.textSecondary,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
