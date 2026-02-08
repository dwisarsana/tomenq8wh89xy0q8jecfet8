import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/widgets/tome_scaffold.dart';
import '../../core/widgets/primary_cta_button.dart';
import '../../core/widgets/secondary_ghost_button.dart';
import '../../core/widgets/prompt_editor_card.dart';
import '../../core/theme/tome_text_styles.dart';
import '../../core/theme/tome_colors.dart';
import 'onboarding_controller.dart';
import 'onboarding_questions.dart';
import 'rating_prompt_sheet.dart';

class OnboardingFlowScreen extends StatefulWidget {
  const OnboardingFlowScreen({super.key});

  @override
  State<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends State<OnboardingFlowScreen> {
  late TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _handleNext(OnboardingController controller) async {
    if (controller.currentIndex == 4 || controller.currentIndex == 8) {
       // Show Rating Prompt
       await showModalBottomSheet(
         context: context,
         backgroundColor: Colors.transparent,
         builder: (context) => const RatingPromptSheet(),
       );
    }

    if (controller.currentIndex == controller.totalSteps - 1) {
      await controller.nextStep(); // Saves data
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/main');
    } else {
      controller.nextStep();
      _textController.clear(); // Clear text for next step if it's text input (though only step 1 is)
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardingController>(
      builder: (context, controller, child) {
        final q = controller.currentQuestion;

        // Sync text controller if revisiting step 1
        if (q.type == OnboardingQuestionType.textInput && controller.currentAnswer != null) {
          if (_textController.text != controller.currentAnswer) {
            _textController.text = controller.currentAnswer;
          }
        }

        return TomeScaffold(
          body: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                // Progress
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(controller.totalSteps, (index) {
                    final isActive = index == controller.currentIndex;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive ? Colors.white : Colors.white24,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 12),
                Text(
                  "Step ${controller.currentIndex + 1} of ${controller.totalSteps}",
                  style: TomeTextStyles.label,
                  textAlign: TextAlign.center,
                ),

                const Spacer(),

                // Question
                Text(
                  q.text,
                  style: TomeTextStyles.displayMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Input Area
                if (q.type == OnboardingQuestionType.textInput)
                  PromptEditorCard(
                    controller: _textController,
                    hintText: "Enter your name...",
                    onChanged: (value) => controller.setAnswer(value),
                    onClear: () {
                      _textController.clear();
                      controller.setAnswer('');
                    },
                  ),

                if (q.type == OnboardingQuestionType.singleSelect || q.type == OnboardingQuestionType.multiSelect)
                  Expanded(
                    child: ListView.separated(
                      itemCount: q.options.length,
                      separatorBuilder: (c, i) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final option = q.options[index];
                        final isSelected = q.type == OnboardingQuestionType.multiSelect
                            ? (controller.currentAnswer as List? ?? []).contains(option)
                            : controller.currentAnswer == option;

                        return GestureDetector(
                          onTap: () {
                            if (q.type == OnboardingQuestionType.singleSelect) {
                              controller.setAnswer(option);
                            } else {
                              controller.toggleMultiSelect(option);
                            }
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected ? TomeColors.electricAzure.withValues(alpha: 0.2) : TomeColors.glassWhiteLow,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected ? TomeColors.electricAzure : Colors.transparent,
                              ),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  option,
                                  style: TomeTextStyles.bodyLarge.copyWith(
                                    color: isSelected ? Colors.white : Colors.white70,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                                const Spacer(),
                                if (isSelected)
                                  const Icon(Icons.check, color: TomeColors.electricAzure),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),


                const Spacer(),

                // Navigation
                Row(
                  children: [
                    if (controller.currentIndex > 0)
                      Expanded(
                        child: SecondaryGhostButton(
                          label: "Back",
                          onPressed: controller.previousStep,
                        ),
                      ),
                    if (controller.currentIndex > 0) const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: PrimaryCTAButton(
                        label: controller.currentIndex == controller.totalSteps - 1 ? "Finish" : "Next",
                        onPressed: controller.canProceed ? () => _handleNext(controller) : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }
}
