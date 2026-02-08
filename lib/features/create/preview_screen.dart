import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/preview_summary_sheet.dart';
import '../../core/theme/tome_colors.dart';
import 'create_controller.dart';
import '../../core/widgets/toast_bridge.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  void _handleGenerate(BuildContext context, CreateController controller) async {
    // Show Loading Overlay
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: TomeColors.electricAzure),
      ),
    );

    final success = await controller.generate();

    if (context.mounted) {
      Navigator.pop(context); // Hide loading

      if (success) {
        Navigator.pushReplacementNamed(context, '/result');
      } else {
        ToastBridge.show(context, "Generation failed. Please try again.", isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // We use a transparent scaffold to overlay the sheet on a blurred background
    // or just a normal page that looks like a sheet.
    // The prompt implies "Presented as large rounded sheet over blurred background".

    final controller = context.watch<CreateController>();

    return TomeScaffold(
      body: Stack(
        children: [
          // Blurred Background (Simulated by dark overlay on top of scaffold gradient)
          Container(color: Colors.black54),

          Align(
            alignment: Alignment.bottomCenter,
            child: PreviewSummarySheet(
              prompt: controller.prompt,
              styleName: controller.currentStyle.name,
              onGenerate: () => _handleGenerate(context, controller),
              onEdit: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
