import 'package:flutter/material.dart';
import '../../core/widgets/primary_cta_button.dart';
import '../../core/widgets/secondary_ghost_button.dart';
import '../../core/theme/tome_text_styles.dart';

class RatingPromptSheet extends StatelessWidget {
  const RatingPromptSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A2E), // Darker sheet bg
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Enjoying Tome AI?", style: TomeTextStyles.headline),
          const SizedBox(height: 16),
          Text(
            "We'd love to hear your feedback to make the experience even better.",
            style: TomeTextStyles.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) => const Icon(Icons.star, color: Colors.amber, size: 32)),
          ),
          const SizedBox(height: 32),
          PrimaryCTAButton(
            label: "Rate Now",
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 12),
          SecondaryGhostButton(
            label: "Later",
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
