class QuizQuestion {
  final String question;
  final String? imageUrl;
  final List<String> options;
  final int correctIndex;

  QuizQuestion({
    required this.question,
    this.imageUrl,
    required this.options,
    required this.correctIndex,
  });
}