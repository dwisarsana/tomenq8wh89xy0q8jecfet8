import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/generation_item.dart';

class MockGenerationService {
  final Uuid _uuid = const Uuid();

  // Simulate API call
  Future<GenerationItem> generate({
    required String prompt,
    required String styleId,
    required GenerationMode mode,
    String? inputImagePath,
  }) async {
    // Artificial delay for realism
    await Future.delayed(const Duration(seconds: 2));

    // In a real app, this would return a URL.
    // Here we return a local placeholder based on style.
    // Since we don't have infinite assets, we cycle through a few generic ones
    // or use a placeholder service if internet is allowed, but strictly prompt says local simulation.
    // We will assume some assets exist or use a color placeholder if assets missing.
    // For now, I'll return a string that represents a "mock" asset path.

    // NOTE: In a real flutter run, we'd need these assets in pubspec.
    // I will use a placeholder logic that the UI can interpret to show a generated gradient or icon.

    return GenerationItem(
      id: _uuid.v4(),
      mode: mode,
      prompt: prompt,
      styleId: styleId,
      inputImagePath: inputImagePath,
      outputImagePath: 'assets/mock_result_${styleId.toLowerCase()}.png',
      // The UI will handle this path and show a fallback if file not found.
      createdAt: DateTime.now(),
    );
  }
}
