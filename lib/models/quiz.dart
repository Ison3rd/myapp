class Quiz {
  final String id;
  final String lessonId;
  final List<Question> questions;

  Quiz({
    required this.id,
    required this.lessonId,
    required this.questions,
  });
}

class Question {
  final String id;
  final String text;
  final List<String> options;
  final int correctAnswerIndex;

  Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctAnswerIndex,
  });
}
