import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/top_context_bar.dart';
import '../../core/widgets/floating_dock_nav.dart';
import '../../core/widgets/project_tile.dart';
import '../../core/widgets/empty_state_view.dart';
import '../../core/widgets/confirmation_sheet.dart';
import 'projects_controller.dart';
import 'project_detail_screen.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Refresh on build to ensure latest data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProjectsController>().refresh();
    });

    return TomeScaffold(
      body: Column(
        children: [
          const TopContextBar(title: "My Projects"),
          Expanded(
            child: Consumer<ProjectsController>(
              builder: (context, controller, child) {
                if (controller.items.isEmpty) {
                  return const EmptyStateView(
                    title: "No Projects Yet",
                    message: "Your creative journey starts here.\nCreate your first masterpiece.",
                    icon: Icons.history_edu,
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100),
                  itemCount: controller.items.length,
                  itemBuilder: (context, index) {
                    final item = controller.items[index];
                    return ProjectTile(
                      item: item,
                      onTap: () {
                         Navigator.push(
                           context,
                           MaterialPageRoute(builder: (_) => ProjectDetailScreen(item: item)),
                         ).then((_) => controller.refresh());
                      },
                      onDelete: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.transparent,
                          builder: (context) => ConfirmationSheet(
                            title: "Delete Project?",
                            message: "This action cannot be undone.",
                            confirmLabel: "Delete",
                            isDestructive: true,
                            onConfirm: () => controller.deleteItem(item.id),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: FloatingDockNav(
        selectedIndex: 1,
        onItemSelected: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/create');
          if (index == 2) Navigator.pushReplacementNamed(context, '/explore');
          if (index == 3) Navigator.pushReplacementNamed(context, '/profile');
        },
      ),
    );
  }
}
