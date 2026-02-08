import 'package:flutter/material.dart';
import 'adaptive_glass_surface.dart';
import '../theme/tome_text_styles.dart';
import '../theme/tome_colors.dart';
import 'primary_cta_button.dart';
import 'secondary_ghost_button.dart';

class PreviewSummarySheet extends StatelessWidget {
  final String prompt;
  final String styleName;
  final VoidCallback onGenerate;
  final VoidCallback onEdit;

  const PreviewSummarySheet({
    super.key,
    required this.prompt,
    required this.styleName,
    required this.onGenerate,
    required this.onEdit,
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text("Ready to Create?", style: TomeTextStyles.headline, textAlign: TextAlign.center),
          const SizedBox(height: 24),

          AdaptiveGlassSurface(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("PROMPT", style: TomeTextStyles.label),
                const SizedBox(height: 8),
                Text(prompt, style: TomeTextStyles.bodyMedium),
                const Divider(color: Colors.white10, height: 24),
                Text("STYLE", style: TomeTextStyles.label),
                const SizedBox(height: 8),
                Text(styleName, style: TomeTextStyles.bodyMedium),
              ],
            ),
          ),

          const SizedBox(height: 32),
          PrimaryCTAButton(label: "Generate Now", onPressed: onGenerate),
          const SizedBox(height: 12),
          SecondaryGhostButton(label: "Back to Edit", onPressed: onEdit),
          const SizedBox(height: 24), // Safe area buffer
        ],
      ),
    );
  }
}
