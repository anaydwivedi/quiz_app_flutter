import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'question_screen.dart';
import 'result_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int currentQuestionIndex = 0;
  int score = 0;
  bool showResult = false;
  bool showStartScreen = true;

  // Called when user selects an answer
  void answerQuestion(int selectedIndex) {
    if (selectedIndex == questions[currentQuestionIndex].correctAnswerIndex) {
      score++;
    }

    setState(() {
      if (currentQuestionIndex + 1 < questions.length) {
        currentQuestionIndex++;
      } else {
        showResult = true; // show result screen at end
      }
    });
  }

  // Start the quiz from the Start Screen
  void startQuiz() {
    setState(() {
      showStartScreen = false;
      // ensure quiz starts from first question if coming from start
      currentQuestionIndex = 0;
      score = 0;
      showResult = false;
    });
  }

  // Reset quiz and go back to Start Screen
  void restartQuiz() {
    setState(() {
      currentQuestionIndex = 0;
      score = 0;
      showResult = false;
      showStartScreen = true; // go back to welcome/start screen
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz App',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: Scaffold(
        backgroundColor: const Color(0xFFE8EAF6),
        body: AnimatedContainer(
  duration: const Duration(seconds: 1),
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: showResult
          ? [Colors.purple.shade300, Colors.indigo.shade900]
          : showStartScreen
              ? [Colors.indigo.shade100, Colors.blue.shade200]
              : [Colors.indigo.shade300, Colors.blue.shade600],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
  child: Center(
    child: AnimatedSwitcher(
      duration: const Duration(milliseconds: 500),
      transitionBuilder: (widget, animation) =>
          FadeTransition(opacity: animation, child: widget),
      child: showStartScreen
          ? Column(
              key: const ValueKey('start'),
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '🎯 Welcome to the Quiz App!',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: startQuiz,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                  ),
                  child: const Text(
                    'Start Quiz',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ],
            )
          : showResult
              ? ResultScreen(
                  key: const ValueKey('result'),
                  score: score,
                  total: questions.length,
                  restartQuiz: restartQuiz,
                )
              : QuestionScreen(
                  key: const ValueKey('quiz'),
                  question: questions[currentQuestionIndex],
                  onAnswerSelected: answerQuestion,
                  questionNumber: currentQuestionIndex + 1,
                  totalQuestions: questions.length,
                ),
    ),
  ),
),

      ),
    );
  }
}