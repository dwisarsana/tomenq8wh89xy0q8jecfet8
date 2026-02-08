class OnboardingAnswer {
  final int stepIndex;
  final String questionId;
  final dynamic answer; // String or List<String>

  OnboardingAnswer({
    required this.stepIndex,
    required this.questionId,
    required this.answer,
  });

  Map<String, dynamic> toJson() => {
        'stepIndex': stepIndex,
        'questionId': questionId,
        'answer': answer,
      };

  factory OnboardingAnswer.fromJson(Map<String, dynamic> json) {
    return OnboardingAnswer(
      stepIndex: json['stepIndex'] as int,
      questionId: json['questionId'] as String,
      answer: json['answer'],
    );
  }
}
