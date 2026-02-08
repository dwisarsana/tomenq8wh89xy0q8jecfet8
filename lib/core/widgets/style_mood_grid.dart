import 'package:flutter/material.dart';
import '../../data/models/style_preset.dart';
import 'style_mood_chip.dart';

class StyleMoodGrid extends StatelessWidget {
  final List<StylePreset> styles;
  final String? selectedStyleId;
  final Function(String) onSelect;

  const StyleMoodGrid({
    super.key,
    required this.styles,
    required this.selectedStyleId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: styles.length,
        itemBuilder: (context, index) {
          final style = styles[index];
          return StyleMoodChip(
            style: style,
            isSelected: style.id == selectedStyleId,
            onTap: () => onSelect(style.id),
          );
        },
      ),
    );
  }
}
