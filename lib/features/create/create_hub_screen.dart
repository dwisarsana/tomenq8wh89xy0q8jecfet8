import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/top_context_bar.dart';
import '../../core/widgets/floating_dock_nav.dart';
import '../../core/widgets/adaptive_glass_surface.dart';
import '../../core/widgets/primary_cta_button.dart';
import '../../core/theme/tome_text_styles.dart';
import '../../core/theme/tome_colors.dart';
import '../../data/models/generation_item.dart';
import 'create_controller.dart';

class CreateHubScreen extends StatelessWidget {
  const CreateHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TomeScaffold(
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: TopContextBar(
              title: "Good Evening, Creative",
              trailing: Icon(CupertinoIcons.settings, color: Colors.white),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(24.0),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildHeroComposer(context),
                const SizedBox(height: 32),
                Text("Quick Modes", style: TomeTextStyles.headline),
                const SizedBox(height: 16),
                _buildQuickModes(context),
                const SizedBox(height: 32),
                Text("Trending Styles", style: TomeTextStyles.headline),
                const SizedBox(height: 16),
                _buildStyleCarousel(context),
                const SizedBox(height: 100), // Bottom padding for dock
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: FloatingDockNav(
        selectedIndex: 0,
        onItemSelected: (index) {
          if (index == 1) Navigator.pushReplacementNamed(context, '/projects');
          if (index == 2) Navigator.pushReplacementNamed(context, '/explore');
          if (index == 3) Navigator.pushReplacementNamed(context, '/profile');
        },
      ),
    );
  }

  Widget _buildHeroComposer(BuildContext context) {
    return AdaptiveGlassSurface(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Create Something New", style: TomeTextStyles.displayMedium),
          const SizedBox(height: 8),
          Text(
            "Turn your ideas into visual reality with our advanced AI engine.",
            style: TomeTextStyles.bodyMedium,
          ),
          const SizedBox(height: 24),
          PrimaryCTAButton(
            label: "Start Creating",
            onPressed: () {
              // Reset draft
              context.read<CreateController>().clearDraft();
              Navigator.pushNamed(context, '/composer');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickModes(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _ModeCard(
            title: "Text to Image",
            icon: CupertinoIcons.text_cursor,
            color: TomeColors.electricAzure,
            onTap: () {
              final ctrl = context.read<CreateController>();
              ctrl.clearDraft();
              ctrl.setMode(GenerationMode.textToImage);
              Navigator.pushNamed(context, '/composer');
            },
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _ModeCard(
            title: "Image to Image",
            icon: CupertinoIcons.photo,
            color: TomeColors.auroraViolet,
            onTap: () {
              final ctrl = context.read<CreateController>();
              ctrl.clearDraft();
              ctrl.setMode(GenerationMode.imageToImage);
              Navigator.pushNamed(context, '/composer');
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStyleCarousel(BuildContext context) {
    final styles = context.read<CreateController>().availableStyles;

    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: styles.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final style = styles[index];
          return GestureDetector(
            onTap: () {
               final ctrl = context.read<CreateController>();
               ctrl.clearDraft();
               ctrl.setStyle(style.id);
               Navigator.pushNamed(context, '/composer');
            },
            child: Container(
              width: 110,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: Colors.black26,
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white10, // Placeholder
                        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                      ),
                      child: const Center(child: Icon(Icons.palette, color: Colors.white24)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(style.name, style: TomeTextStyles.label),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ModeCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AdaptiveGlassSurface(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(title, style: TomeTextStyles.label.copyWith(fontSize: 12), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
