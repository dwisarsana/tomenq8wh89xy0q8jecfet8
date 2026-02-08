import '../models/style_preset.dart';

class PresetRepository {
  // Mock data source
  List<StylePreset> getStylePresets() {
    return const [
      StylePreset(
        id: 'cinematic',
        name: 'Cinematic',
        description: 'High contrast, dramatic lighting',
        assetPath: 'assets/styles/cinematic.jpg',
      ),
      StylePreset(
        id: 'anime',
        name: 'Anime',
        description: 'Vibrant, cel-shaded look',
        assetPath: 'assets/styles/anime.jpg',
      ),
      StylePreset(
        id: 'cyberpunk',
        name: 'Cyberpunk',
        description: 'Neon lights, futuristic tech',
        assetPath: 'assets/styles/cyberpunk.jpg',
      ),
      StylePreset(
        id: 'oil_painting',
        name: 'Oil Painting',
        description: 'Textured brushstrokes, classic',
        assetPath: 'assets/styles/oil.jpg',
      ),
      StylePreset(
        id: 'minimalist',
        name: 'Minimalist',
        description: 'Clean lines, flat colors',
        assetPath: 'assets/styles/minimal.jpg',
      ),
      StylePreset(
        id: 'scifi',
        name: 'Sci-Fi 3D',
        description: 'Hyper-realistic render',
        assetPath: 'assets/styles/scifi.jpg',
      ),
    ];
  }
}
