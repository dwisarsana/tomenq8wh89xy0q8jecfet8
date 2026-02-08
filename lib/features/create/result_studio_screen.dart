import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/result_action_strip.dart';
import '../../core/widgets/primary_cta_button.dart';
import '../../core/widgets/secondary_ghost_button.dart';
import '../../core/widgets/adaptive_glass_surface.dart';
import '../../core/widgets/before_after_slider.dart';
import '../../core/theme/tome_text_styles.dart';
import '../../data/models/generation_item.dart';
import 'create_controller.dart';
import '../../core/widgets/toast_bridge.dart';

class ResultStudioScreen extends StatelessWidget {
  const ResultStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CreateController>();
    final result = controller.lastResult;

    if (result == null) {
      return const TomeScaffold(body: Center(child: Text("No result found")));
    }

    // Mock Before Widget (Placeholder or Source Image)
    late Widget beforeWidget;
    if (result.mode == GenerationMode.imageToImage && result.inputImagePath != null) {
      // In real app: Image.file(File(result.inputImagePath!))
      beforeWidget = Container(
        color: Colors.grey[900],
        child: const Center(child: Icon(Icons.image, size: 48, color: Colors.white24)),
      );
    } else {
       beforeWidget = Container(
        color: Colors.black,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(
              result.prompt,
              style: TomeTextStyles.bodyMedium.copyWith(color: Colors.white24),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    // Mock After Widget (Placeholder for output)
    Widget afterWidget = Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple, Colors.blueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.auto_awesome, size: 64, color: Colors.white),
            const SizedBox(height: 16),
            Text("Generated Art", style: TomeTextStyles.headline),
          ],
        ),
      ),
    );

    return TomeScaffold(
      safeArea: true,
      body: Column(
        children: [
          const CupertinoNavigationBar(
            middle: Text("Result Studio", style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.transparent,
            border: null,
          ),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Stage
                  SizedBox(
                    height: 400,
                    width: double.infinity,
                    child: BeforeAfterSlider(
                      before: beforeWidget,
                      after: afterWidget,
                    ),
                  ),

                  // Metadata
                  AdaptiveGlassSurface(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("PROMPT", style: TomeTextStyles.label),
                        const SizedBox(height: 8),
                        Text(result.prompt, style: TomeTextStyles.bodyMedium),
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("STYLE", style: TomeTextStyles.label),
                                Text(controller.currentStyle.name, style: TomeTextStyles.bodyMedium),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text("MODE", style: TomeTextStyles.label),
                                Text(result.mode == GenerationMode.textToImage ? "Text to Image" : "Image to Image", style: TomeTextStyles.bodyMedium),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Actions
                  ResultActionStrip(
                    onSave: () => ToastBridge.show(context, "Saved to Gallery"),
                    onShare: () => ToastBridge.show(context, "Shared!"),
                    onViewFull: () => ToastBridge.show(context, "Full Screen Mode"),
                  ),

                  const SizedBox(height: 32),

                  // Dual CTA
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: SecondaryGhostButton(
                            label: "Finish",
                            onPressed: () {
                              // Clear draft and go home
                              controller.clearDraft();
                              Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: PrimaryCTAButton(
                            label: "Re-Generate",
                            onPressed: () {
                              // Go back to composer, keep prompt
                              Navigator.pop(context); // Pop result
                              Navigator.pop(context); // Pop preview
                              // We are back at Composer with state intact
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
