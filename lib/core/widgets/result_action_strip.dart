import 'package:flutter/cupertino.dart';
import 'icon_glass_button.dart';

class ResultActionStrip extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onShare;
  final VoidCallback onViewFull;

  const ResultActionStrip({
    super.key,
    required this.onSave,
    required this.onShare,
    required this.onViewFull,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconGlassButton(icon: CupertinoIcons.arrow_down_to_line, onTap: onSave, size: 56),
        const SizedBox(width: 24),
        IconGlassButton(icon: CupertinoIcons.share, onTap: onShare, size: 56),
        const SizedBox(width: 24),
        IconGlassButton(icon: CupertinoIcons.fullscreen, onTap: onViewFull, size: 56),
      ],
    );
  }
}
