import 'package:flutter/material.dart';
import '../../data/models/onboarding_answer.dart';
import '../../data/repositories/user_repository.dart';
import 'onboarding_questions.dart';

class OnboardingController extends ChangeNotifier {
  final UserRepository _userRepository;

  int _currentIndex = 0;
  final Map<String, dynamic> _answers = {};

  OnboardingController(this._userRepository);

  int get currentIndex => _currentIndex;
  int get totalSteps => kOnboardingQuestions.length;
  OnboardingQuestion get currentQuestion => kOnboardingQuestions[_currentIndex];

  dynamic get currentAnswer => _answers[currentQuestion.id];

  bool get canProceed {
    final answer = _answers[currentQuestion.id];
    if (answer == null) return false;
    if (answer is String && answer.isEmpty) return false;
    if (answer is List && answer.isEmpty) return false;
    return true;
  }

  void setAnswer(dynamic value) {
    _answers[currentQuestion.id] = value;
    notifyListeners();
  }

  void toggleMultiSelect(String option) {
    final List<String> current = List<String>.from(_answers[currentQuestion.id] ?? []);
    if (current.contains(option)) {
      current.remove(option);
    } else {
      current.add(option);
    }
    _answers[currentQuestion.id] = current;
    notifyListeners();
  }

  Future<void> nextStep() async {
    if (_currentIndex < totalSteps - 1) {
      _currentIndex++;
      notifyListeners();
    } else {
      await _finish();
    }
  }

  void previousStep() {
    if (_currentIndex > 0) {
      _currentIndex--;
      notifyListeners();
    }
  }

  Future<void> _finish() async {
    // Save everything
    final List<OnboardingAnswer> answerList = _answers.entries.map((e) {
      return OnboardingAnswer(
        stepIndex: 0, // Not critical for storage logic here, implies order
        questionId: e.key,
        answer: e.value,
      );
    }).toList();

    final name = _answers['name'] as String? ?? 'User';

    await _userRepository.saveOnboardingAnswers(answerList);
    await _userRepository.updateProfile(
      name: name,
      onboardingDone: true,
    );
  }
}
