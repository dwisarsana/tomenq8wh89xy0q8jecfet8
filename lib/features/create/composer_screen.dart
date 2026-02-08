import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/segmented_mode_switch.dart';
import '../../core/widgets/prompt_editor_card.dart';
import '../../core/widgets/style_mood_grid.dart';
import '../../core/widgets/primary_cta_button.dart';
import '../../core/theme/tome_text_styles.dart';
import '../../core/theme/tome_colors.dart';
import '../../data/models/generation_item.dart';
import 'create_controller.dart';
import '../../core/widgets/adaptive_glass_surface.dart';

class ComposerScreen extends StatefulWidget {
  const ComposerScreen({super.key});

  @override
  State<ComposerScreen> createState() => _ComposerScreenState();
}

class _ComposerScreenState extends State<ComposerScreen> {
  late TextEditingController _promptController;

  @override
  void initState() {
    super.initState();
    final ctrl = context.read<CreateController>();
    _promptController = TextEditingController(text: ctrl.prompt);
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CreateController>(
      builder: (context, controller, _) {
        // Sync text if needed (e.g. prompt starters)
        if (_promptController.text != controller.prompt) {
           _promptController.value = _promptController.value.copyWith(
             text: controller.prompt,
             selection: TextSelection.collapsed(offset: controller.prompt.length),
           );
        }

        return TomeScaffold(
          safeArea: true,
          body: Column(
            children: [
              const CupertinoNavigationBar(
                middle: Text("New Creation", style: TextStyle(color: Colors.white)),
                backgroundColor: Colors.transparent,
                border: null,
                leading: CupertinoNavigationBarBackButton(color: Colors.white),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Mode Switch
                      SegmentedModeSwitch(
                        selectedIndex: controller.selectedMode.index,
                        onValueChanged: (index) {
                          controller.setMode(GenerationMode.values[index]);
                        },
                        labels: const ["Text to Image", "Image to Image"],
                      ),
                      const SizedBox(height: 24),

                      // Prompt Input
                      PromptEditorCard(
                        controller: _promptController,
                        hintText: "Describe your imagination...",
                        onChanged: (val) => controller.setPrompt(val),
                        onClear: () {
                          _promptController.clear();
                          controller.setPrompt("");
                        },
                      ),

                      const SizedBox(height: 24),

                      // Source Image (if Img2Img)
                      if (controller.selectedMode == GenerationMode.imageToImage) ...[
                        Text("SOURCE IMAGE", style: TomeTextStyles.label),
                        const SizedBox(height: 12),
                        _buildSourceImagePicker(context, controller),
                        const SizedBox(height: 24),
                      ],

                      // Style Selector
                      Text("STYLE & MOOD", style: TomeTextStyles.label),
                      const SizedBox(height: 12),
                      StyleMoodGrid(
                        styles: controller.availableStyles,
                        selectedStyleId: controller.selectedStyleId,
                        onSelect: (id) => controller.setStyle(id),
                      ),

                      const SizedBox(height: 24),

                      // Advanced Controls (UI Only)
                      Text("ADVANCED", style: TomeTextStyles.label),
                      const SizedBox(height: 12),
                      _buildAdvancedControls(),

                      const SizedBox(height: 100), // Bottom padding
                    ],
                  ),
                ),
              ),

              // Bottom Bar
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: TomeColors.midnightGraphite,
                  border: Border(top: BorderSide(color: TomeColors.separator)),
                ),
                child: PrimaryCTAButton(
                  label: "Continue",
                  onPressed: (controller.prompt.isNotEmpty &&
                             (controller.selectedMode == GenerationMode.textToImage || controller.inputImagePath != null))
                      ? () => Navigator.pushNamed(context, '/preview')
                      : null,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSourceImagePicker(BuildContext context, CreateController controller) {
    if (controller.inputImagePath != null) {
      return Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.file(
              File(controller.inputImagePath!),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: controller.removeInputImage,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      );
    }

    return GestureDetector(
      onTap: controller.pickInputImage,
      child: AdaptiveGlassSurface(
        height: 120,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(CupertinoIcons.camera, color: Colors.white54, size: 32),
              const SizedBox(height: 8),
              Text("Upload Source Image", style: TomeTextStyles.bodyMedium),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdvancedControls() {
    return AdaptiveGlassSurface(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Text("Creativity", style: TomeTextStyles.bodyMedium),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    activeTrackColor: TomeColors.electricAzure,
                    thumbColor: Colors.white,
                    overlayColor: TomeColors.electricAzure.withValues(alpha: 0.2),
                  ),
                  child: Slider(
                    value: 0.7,
                    onChanged: (val) {},
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
