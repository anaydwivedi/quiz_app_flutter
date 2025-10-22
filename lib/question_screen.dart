import 'package:flutter/material.dart';
import 'data/questions.dart';

class QuestionScreen extends StatelessWidget {
  final Question question;
  final void Function(int) onAnswerSelected;
  final int questionNumber;
  final int totalQuestions;

  const QuestionScreen({
    super.key,
    required this.question,
    required this.onAnswerSelected,
    required this.questionNumber,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
  'Question $questionNumber of $totalQuestions',
  style: const TextStyle(fontSize: 18, color: Colors.grey),
),
const SizedBox(height: 10),

// ✅ PROGRESS BAR
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
  child: LinearProgressIndicator(
    value: questionNumber / totalQuestions,
    backgroundColor: Colors.indigo.shade100,
    color: Colors.indigo,
    minHeight: 10,
  ),
),
const SizedBox(height: 20),

Text(
  question.questionText,
  style: const TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.indigo,
  ),
  textAlign: TextAlign.center,
),
const SizedBox(height: 30),

          ...question.answers.asMap().entries.map((entry) {
            int index = entry.key;
            String answer = entry.value;
            return Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ElevatedButton(
                onPressed: () => onAnswerSelected(index),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  answer,
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
