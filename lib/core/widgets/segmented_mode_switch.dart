import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../theme/tome_text_styles.dart';

class SegmentedModeSwitch extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onValueChanged;
  final List<String> labels;

  const SegmentedModeSwitch({
    super.key,
    required this.selectedIndex,
    required this.onValueChanged,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: CupertinoSlidingSegmentedControl<int>(
        groupValue: selectedIndex,
        onValueChanged: (int? value) {
          if (value != null) {
            onValueChanged(value);
          }
        },
        children: {
          for (int i = 0; i < labels.length; i++)
            i: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                labels[i],
                style: TomeTextStyles.label.copyWith(
                  color: selectedIndex == i ? Colors.white : Colors.white54,
                  fontWeight: selectedIndex == i ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
        },
        thumbColor: Color(0xFF2C2C3A),
        backgroundColor: const Color(0xFF1C1C28),
      ),
    );
  }
}
