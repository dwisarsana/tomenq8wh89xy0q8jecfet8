import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/adaptive_glass_surface.dart';
import '../../core/theme/tome_text_styles.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TomeScaffold(
      body: CustomScrollView(
        slivers: [
          const CupertinoSliverNavigationBar(
            largeTitle: Text("Explore", style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.transparent,
            border: null,
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildSectionHeader("Trending Now"),
                const SizedBox(height: 16),
                _buildTrendingCarousel(),
                const SizedBox(height: 32),
                _buildSectionHeader("Prompt Starters"),
                const SizedBox(height: 16),
                _buildPromptStarters(),
              ]),
            ),
          ),
        ],
      ),
    );

  }

  Widget _buildSectionHeader(String title) {
    return Text(title, style: TomeTextStyles.headline);
  }

  Widget _buildTrendingCarousel() {
    return SizedBox(
      height: 200,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return AdaptiveGlassSurface(
            width: 150,
            child: Container(
              color: Colors.white10, // Mock Image
              child: Center(child: Text("#${index + 1}", style: TomeTextStyles.displayMedium.copyWith(color: Colors.white10))),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPromptStarters() {
    final starters = [
      "A futuristic city with neon lights and flying cars...",
      "Portrait of a warrior in golden armor...",
      "Abstract geometric shapes floating in void...",
      "Cozy cabin in snowy woods at sunset...",
      "Cyberpunk street food vendor...",
    ];

    return Column(
      children: starters.map((prompt) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: AdaptiveGlassSurface(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const Icon(Icons.lightbulb_outline, color: Colors.amber),
              const SizedBox(width: 16),
              Expanded(child: Text(prompt, style: TomeTextStyles.bodyMedium)),
              const Icon(Icons.copy, color: Colors.white24, size: 16),
            ],
          ),
        ),
      )).toList(),
    );
  }
}
