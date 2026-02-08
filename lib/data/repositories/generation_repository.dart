import '../services/local_storage_service.dart';
import '../services/mock_generation_service.dart';
import '../models/generation_item.dart';

class GenerationRepository {
  final LocalStorageService _storage;
  final MockGenerationService _api;

  GenerationRepository(this._storage, this._api);

  List<GenerationItem> getHistory() {
    return _storage.getGenerationHistory();
  }

  Future<GenerationItem> createGeneration({
    required String prompt,
    required String styleId,
    required GenerationMode mode,
    String? inputImagePath,
  }) async {
    final item = await _api.generate(
      prompt: prompt,
      styleId: styleId,
      mode: mode,
      inputImagePath: inputImagePath,
    );

    final history = getHistory();
    // Add to start
    final newHistory = [item, ...history];
    await _storage.saveGenerationHistory(newHistory);

    return item;
  }

  Future<void> deleteGeneration(String id) async {
    final history = getHistory();
    history.removeWhere((item) => item.id == id);
    await _storage.saveGenerationHistory(history);
  }
}
