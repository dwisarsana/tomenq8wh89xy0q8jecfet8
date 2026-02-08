import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/models/generation_item.dart';
import '../../data/repositories/generation_repository.dart';
import '../../data/repositories/preset_repository.dart';
import '../../data/models/style_preset.dart';

class CreateController extends ChangeNotifier {
  final GenerationRepository _generationRepository;
  final PresetRepository _presetRepository;

  // Draft State
  GenerationMode _selectedMode = GenerationMode.textToImage;
  String _prompt = "";
  String _selectedStyleId = "cinematic";
  String? _inputImagePath;

  bool _isGenerating = false;
  GenerationItem? _lastResult;

  CreateController(this._generationRepository, this._presetRepository);

  // Getters
  GenerationMode get selectedMode => _selectedMode;
  String get prompt => _prompt;
  String get selectedStyleId => _selectedStyleId;
  String? get inputImagePath => _inputImagePath;
  bool get isGenerating => _isGenerating;
  GenerationItem? get lastResult => _lastResult;

  List<StylePreset> get availableStyles => _presetRepository.getStylePresets();
  StylePreset get currentStyle => availableStyles.firstWhere(
        (s) => s.id == _selectedStyleId,
        orElse: () => availableStyles.first,
      );

  // Setters
  void setMode(GenerationMode mode) {
    _selectedMode = mode;
    notifyListeners();
  }

  void setPrompt(String value) {
    _prompt = value;
    notifyListeners();
  }

  void setStyle(String styleId) {
    _selectedStyleId = styleId;
    notifyListeners();
  }

  Future<void> pickInputImage() async {
    final picker = ImagePicker();
    final xFile = await picker.pickImage(source: ImageSource.gallery);
    if (xFile != null) {
      _inputImagePath = xFile.path;
      notifyListeners();
    }
  }

  void removeInputImage() {
    _inputImagePath = null;
    notifyListeners();
  }

  void clearDraft() {
    _prompt = "";
    _inputImagePath = null;
    _selectedStyleId = "cinematic";
    _lastResult = null;
    notifyListeners();
  }

  // Actions
  Future<bool> generate() async {
    if (_prompt.isEmpty) return false;
    if (_selectedMode == GenerationMode.imageToImage && _inputImagePath == null) return false;

    _isGenerating = true;
    notifyListeners();

    try {
      _lastResult = await _generationRepository.createGeneration(
        prompt: _prompt,
        styleId: _selectedStyleId,
        mode: _selectedMode,
        inputImagePath: _inputImagePath,
      );
      _isGenerating = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isGenerating = false;
      notifyListeners();
      return false;
    }
  }
}
