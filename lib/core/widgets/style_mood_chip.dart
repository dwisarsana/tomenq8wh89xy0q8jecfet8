import 'package:flutter/material.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';
import '../../data/models/style_preset.dart';

class StyleMoodChip extends StatelessWidget {
  final StylePreset style;
  final bool isSelected;
  final VoidCallback onTap;

  const StyleMoodChip({
    super.key,
    required this.style,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 100,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: isSelected ? TomeColors.electricAzure.withValues(alpha: 0.2) : TomeColors.glassWhiteLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? TomeColors.electricAzure : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Mock Thumbnail
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.black26,
                shape: BoxShape.circle,
                // In real app, Image.asset(style.assetPath)
                border: Border.all(color: Colors.white10),
              ),
              child: const Icon(Icons.palette, color: Colors.white54, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              style.name,
              style: TomeTextStyles.label.copyWith(
                color: isSelected ? Colors.white : Colors.white70,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
