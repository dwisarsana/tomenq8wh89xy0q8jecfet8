enum GenerationMode { textToImage, imageToImage }

class GenerationItem {
  final String id;
  final GenerationMode mode;
  final String prompt;
  final String styleId;
  final String? inputImagePath; // For Img2Img
  final String outputImagePath; // Local asset path
  final DateTime createdAt;

  GenerationItem({
    required this.id,
    required this.mode,
    required this.prompt,
    required this.styleId,
    this.inputImagePath,
    required this.outputImagePath,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'mode': mode.index,
        'prompt': prompt,
        'styleId': styleId,
        'inputImagePath': inputImagePath,
        'outputImagePath': outputImagePath,
        'createdAt': createdAt.toIso8601String(),
      };

  factory GenerationItem.fromJson(Map<String, dynamic> json) {
    return GenerationItem(
      id: json['id'] as String,
      mode: GenerationMode.values[json['mode'] as int],
      prompt: json['prompt'] as String,
      styleId: json['styleId'] as String,
      inputImagePath: json['inputImagePath'] as String?,
      outputImagePath: json['outputImagePath'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
