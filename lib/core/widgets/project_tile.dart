import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/generation_item.dart';
import '../theme/tome_colors.dart';
import '../theme/tome_text_styles.dart';
import 'package:flutter/cupertino.dart';
import '../../core/widgets/adaptive_glass_surface.dart';

class ProjectTile extends StatelessWidget {
  final GenerationItem item;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const ProjectTile({
    super.key,
    required this.item,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoContextMenu(
      enableHapticFeedback: true,
      actions: [
        CupertinoContextMenuAction(
          onPressed: () {
            Navigator.pop(context);
            // Share logic would go here
          },
          trailingIcon: CupertinoIcons.share,
          child: const Text('Share'),
        ),
        CupertinoContextMenuAction(
          isDestructiveAction: true,
          onPressed: () {
            Navigator.pop(context);
            onDelete();
          },
          trailingIcon: CupertinoIcons.delete,
          child: const Text('Delete'),
        ),
      ],
      child: GestureDetector(
        onTap: onTap,
        child: AdaptiveGlassSurface(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Thumbnail
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Colors.black26,
                  // In real app: Image.file(File(item.outputImagePath))
                  border: Border.all(color: Colors.white10),
                ),
                child: const Icon(Icons.image, color: Colors.white24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: item.mode == GenerationMode.textToImage
                                ? TomeColors.electricAzure.withValues(alpha: 0.2)
                                : TomeColors.auroraViolet.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            item.mode == GenerationMode.textToImage ? "TXT2IMG" : "IMG2IMG",
                            style: TomeTextStyles.label.copyWith(fontSize: 10),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          DateFormat.MMMd().format(item.createdAt),
                          style: TomeTextStyles.label.copyWith(color: Colors.white30),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.prompt,
                      style: TomeTextStyles.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 40), // Space for where the menu button used to be
            ],
          ),
        ),
      ),
    );
  }
}
