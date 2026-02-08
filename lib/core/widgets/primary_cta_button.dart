import 'package:flutter/material.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';
import '../theme/tome_gradients.dart';
import '../theme/tome_radius.dart';
import '../theme/tome_shadows.dart';

class PrimaryCTAButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isFullWidth;

  const PrimaryCTAButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isFullWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isFullWidth ? double.infinity : null,
      height: 56,
      decoration: BoxDecoration(
        gradient: onPressed != null ? TomeGradients.primaryButton : null,
        color: onPressed == null ? TomeColors.glassWhiteLow : null,
        borderRadius: TomeRadius.large,
        boxShadow: onPressed != null ? TomeShadows.glow : [],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: TomeRadius.large,
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    label,
                    style: TomeTextStyles.button,
                  ),
          ),
        ),
      ),
    );
  }
}
