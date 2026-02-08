import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/top_context_bar.dart';
import '../../core/widgets/adaptive_glass_surface.dart';
import '../../core/widgets/icon_glass_button.dart';
import '../../core/widgets/confirmation_sheet.dart';
import '../../core/theme/tome_text_styles.dart';
import '../../data/models/generation_item.dart';
import 'projects_controller.dart';
import '../../core/widgets/toast_bridge.dart';

class ProjectDetailScreen extends StatelessWidget {
  final GenerationItem item;

  const ProjectDetailScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return TomeScaffold(
      body: Stack(
        children: [
          // Full Screen Image
          Positioned.fill(
            child: InteractiveViewer(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.blueAccent], // Placeholder for image
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(child: Icon(Icons.image, size: 100, color: Colors.white24)),
              ),
            ),
          ),

          // Top Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: TopContextBar(
                title: "",
                showBack: true,
                onBack: () => Navigator.pop(context),
                trailing: Row(
                  children: [
                    IconGlassButton(
                      icon: CupertinoIcons.share,
                      size: 40,
                      onTap: () => ToastBridge.show(context, "Shared!"),
                    ),
                    const SizedBox(width: 12),
                    IconGlassButton(
                      icon: CupertinoIcons.delete,
                      size: 40,
                      onTap: () {
                         showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.transparent,
                          builder: (context) => ConfirmationSheet(
                            title: "Delete Project?",
                            message: "This action cannot be undone.",
                            confirmLabel: "Delete",
                            isDestructive: true,
                            onConfirm: () {
                               context.read<ProjectsController>().deleteItem(item.id);
                               Navigator.pop(context); // Close detail
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Info
          Positioned(
            bottom: 32,
            left: 16,
            right: 16,
            child: AdaptiveGlassSurface(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text("PROMPT", style: TomeTextStyles.label),
                   const SizedBox(height: 8),
                   Text(
                     item.prompt,
                     style: TomeTextStyles.bodyMedium,
                     maxLines: 3,
                     overflow: TextOverflow.ellipsis,
                   ),
                   const SizedBox(height: 8),
                   Text(
                     item.createdAt.toString(),
                     style: TomeTextStyles.label.copyWith(color: Colors.white30),
                   ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
