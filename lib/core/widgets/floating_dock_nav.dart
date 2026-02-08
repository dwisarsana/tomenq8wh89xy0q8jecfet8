import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';

class FloatingDockNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const FloatingDockNav({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 34, left: 24, right: 24), // Above home indicator
      height: 72,
      decoration: BoxDecoration(
        color: const Color(0xB314141E), // Obsidian Glass with opacity
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: TomeColors.separator),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 20,
            offset: Offset(0, 10),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _DockItem(
                icon: CupertinoIcons.add_circled,
                label: 'Create',
                isSelected: selectedIndex == 0,
                onTap: () => onItemSelected(0),
              ),
              _DockItem(
                icon: CupertinoIcons.rectangle_stack,
                label: 'Projects',
                isSelected: selectedIndex == 1,
                onTap: () => onItemSelected(1),
              ),
              _DockItem(
                icon: CupertinoIcons.compass,
                label: 'Explore',
                isSelected: selectedIndex == 2,
                onTap: () => onItemSelected(2),
              ),
              _DockItem(
                icon: CupertinoIcons.person_circle,
                label: 'Profile',
                isSelected: selectedIndex == 3,
                onTap: () => onItemSelected(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _DockItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? TomeColors.electricAzure : TomeColors.textSecondary;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
               color: isSelected ? TomeColors.electricAzure.withValues(alpha: 0.2) : Colors.transparent,
               shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TomeTextStyles.label.copyWith(
              color: color,
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
            ),
          ),
        ],
      ),
    );
  }
}
