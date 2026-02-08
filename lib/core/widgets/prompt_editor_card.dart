import 'package:flutter/material.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';
import 'adaptive_glass_surface.dart';

class PromptEditorCard extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final VoidCallback? onClear;
  final Function(String)? onChanged;

  const PromptEditorCard({
    super.key,
    required this.controller,
    required this.hintText,
    this.onClear,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return AdaptiveGlassSurface(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("PROMPT", style: TomeTextStyles.label),
              if (onClear != null && controller.text.isNotEmpty)
                GestureDetector(
                  onTap: onClear,
                  child: Text("Clear", style: TomeTextStyles.label.copyWith(color: TomeColors.electricAzure)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: controller,
            onChanged: onChanged,
            style: TomeTextStyles.bodyLarge,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: TomeTextStyles.bodyLarge.copyWith(color: Colors.white30),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
