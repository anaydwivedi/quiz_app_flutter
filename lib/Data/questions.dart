class Question {
  final String questionText;
  final List<String> answers;
  final int correctAnswerIndex;

  Question({
    required this.questionText,
    required this.answers,
    required this.correctAnswerIndex,
  });
}

final questions = [
  Question(
    questionText: 'What is the capital of France?',
    answers: ['Berlin', 'London', 'Paris', 'Rome'],
    correctAnswerIndex: 2,
  ),
  Question(
    questionText: 'Who developed Flutter?',
    answers: ['Apple', 'Google', 'Microsoft', 'Facebook'],
    correctAnswerIndex: 1,
  ),
  Question(
    questionText: 'Which language does Flutter use?',
    answers: ['Dart', 'Java', 'Kotlin', 'Swift'],
    correctAnswerIndex: 0,
  ),
];
