class OnboardingQuestion {
  final String id;
  final String text;
  final OnboardingQuestionType type;
  final List<String> options;

  const OnboardingQuestion({
    required this.id,
    required this.text,
    required this.type,
    this.options = const [],
  });
}

enum OnboardingQuestionType { textInput, singleSelect, multiSelect }

const List<OnboardingQuestion> kOnboardingQuestions = [
  // Step 1
  OnboardingQuestion(
    id: 'name',
    text: "What should we call you?",
    type: OnboardingQuestionType.textInput,
  ),
  // Step 2
  OnboardingQuestion(
    id: 'role',
    text: "Which describes you best?",
    type: OnboardingQuestionType.singleSelect,
    options: ["Artist", "Designer", "Writer", "Developer", "Hobbyist"],
  ),
  // Step 3
  OnboardingQuestion(
    id: 'goal',
    text: "What brings you to Tome AI?",
    type: OnboardingQuestionType.multiSelect,
    options: ["Inspiration", "Concept Art", "Storyboarding", "Just for Fun"],
  ),
  // Step 4
  OnboardingQuestion(
    id: 'style_preference',
    text: "Favorite visual style?",
    type: OnboardingQuestionType.singleSelect,
    options: ["Realistic", "Anime", "Surreal", "Minimalist", "Cyberpunk"],
  ),
  // Step 5
  OnboardingQuestion(
    id: 'frequency',
    text: "How often do you create?",
    type: OnboardingQuestionType.singleSelect,
    options: ["Daily", "Weekly", "Occasionally"],
  ),
  // Step 6
  OnboardingQuestion(
    id: 'expertise',
    text: "Experience with AI Art?",
    type: OnboardingQuestionType.singleSelect,
    options: ["Beginner", "Intermediate", "Expert"],
  ),
  // Step 7
  OnboardingQuestion(
    id: 'themes',
    text: "Interested themes?",
    type: OnboardingQuestionType.multiSelect,
    options: ["Sci-Fi", "Fantasy", "Nature", "Urban", "Portrait"],
  ),
  // Step 8
  OnboardingQuestion(
    id: 'platform',
    text: "Where do you share art?",
    type: OnboardingQuestionType.multiSelect,
    options: ["Instagram", "Twitter/X", "ArtStation", "Behance", "Private"],
  ),
  // Step 9
  OnboardingQuestion(
    id: 'color_palette',
    text: "Preferred color mood?",
    type: OnboardingQuestionType.singleSelect,
    options: ["Vibrant", "Pastel", "Dark/Moody", "Monochrome"],
  ),
  // Step 10
  OnboardingQuestion(
    id: 'notification',
    text: "Enable daily inspiration?",
    type: OnboardingQuestionType.singleSelect,
    options: ["Yes, please", "No, thanks"],
  ),
];
