import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/project_tile.dart';
import '../../core/widgets/empty_state_view.dart';
import 'projects_controller.dart';
import 'project_detail_screen.dart';

import '../../core/widgets/skeleton_loader.dart';
import '../../core/widgets/adaptive_glass_surface.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Refresh on build to ensure latest data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProjectsController>().refresh();
    });

    return TomeScaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          CupertinoSliverRefreshControl(
            onRefresh: () async {
              await context.read<ProjectsController>().refresh();
            },
          ),
          const CupertinoSliverNavigationBar(
            largeTitle: Text("Projects", style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.transparent,
            border: null,
          ),
          Consumer<ProjectsController>(
            builder: (context, controller, child) {
              if (controller.isLoading) {
                 return SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        return const AdaptiveGlassSurface(
                          margin: EdgeInsets.only(bottom: 12),
                          padding: EdgeInsets.all(12),
                          child: Row(
                            children: [
                              SkeletonLoader(width: 80, height: 80),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SkeletonLoader(width: 40, height: 16),
                                        Spacer(),
                                        SkeletonLoader(width: 60, height: 12),
                                      ],
                                    ),
                                    SizedBox(height: 8),
                                    SkeletonLoader(width: double.infinity, height: 14),
                                    SizedBox(height: 4),
                                    SkeletonLoader(width: 150, height: 14),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      childCount: 5,
                    ),
                  ),
                );
              }

              if (controller.items.isEmpty) {
                return const SliverFillRemaining(
                  child: EmptyStateView(
                    title: "No Projects Yet",
                    message: "Your creative journey starts here.\nCreate your first masterpiece.",
                    icon: Icons.history_edu,
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final item = controller.items[index];
                      return Dismissible(
                        key: ValueKey(item.id),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20, bottom: 12),
                          color: Colors.red,
                          child: const Icon(CupertinoIcons.delete, color: Colors.white),
                        ),
                        confirmDismiss: (direction) async {
                          return await showCupertinoDialog(
                            context: context,
                            builder: (context) => CupertinoAlertDialog(
                              title: const Text('Delete Project?'),
                              content: const Text('This action cannot be undone.'),
                              actions: [
                                CupertinoDialogAction(
                                  isDestructiveAction: true,
                                  onPressed: () => Navigator.pop(context, true),
                                  child: const Text('Delete'),
                                ),
                                CupertinoDialogAction(
                                  onPressed: () => Navigator.pop(context, false),
                                  child: const Text('Cancel'),
                                ),
                              ],
                            ),
                          );
                        },
                        onDismissed: (direction) {
                          controller.deleteItem(item.id);
                        },
                        child: ProjectTile(
                          item: item,
                          onTap: () {
                             Navigator.push(
                               context,
                               CupertinoPageRoute(builder: (_) => ProjectDetailScreen(item: item)),
                             ).then((_) => controller.refresh());
                          },
                          // Context menu handles long press, so we remove the explicit delete button action here
                          // or keep it as alternative
                          onDelete: () {
                             // Copied from confirmDismiss logic if needed for button tap
                             // But Dismissible handles swipe
                          },
                        ),
                      );
                    },
                    childCount: controller.items.length,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );

  }
}
