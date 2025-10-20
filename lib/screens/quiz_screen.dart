

import 'dart:async'; // Required for the Timer
import 'package:flutter/material.dart';
import '../questions.dart'; // Import our questions
import 'results_screens.dart';


class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // State variables
  int _currentQuestionIndex = 0;
  final Map<int, int> _selectedAnswers = {}; // Map to store user's answers
  Timer? _timer;
  int _secondsLeft = 15; // Timer for each question

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel(); // Cancel any existing timer
    _secondsLeft = 15;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() {
          _secondsLeft--;
        });
      } else {
        _goToNextQuestion();
      }
    });
  }

  void _goToNextQuestion() {
    if (_currentQuestionIndex < questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
      _startTimer();
    } else {
    // End of the quiz
    _timer?.cancel();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => ResultsScreen(selectedAnswers: _selectedAnswers),
      ),
    );
  }
  }

  void _goToPreviousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
      _startTimer();
    }
  }

  void _answerQuestion(int selectedOptionIndex) {
    setState(() {
      _selectedAnswers[_currentQuestionIndex] = selectedOptionIndex;
    });
    // Optional: move to next question immediately after answering
    // _goToNextQuestion();
  }

  @override
  void dispose() {
    _timer?.cancel(); // Important to cancel timer to avoid memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[_currentQuestionIndex];
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Tech Quiz (${_currentQuestionIndex + 1}/${questions.length})'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Timer Display
            Text(
              'Time Left: $_secondsLeft s',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: _secondsLeft <= 5 ? Colors.red : Colors.black,
              ),
            ),
            const SizedBox(height: 20),

            // Question Text
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                currentQuestion.questionText,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 30),

            // Options
            ...List.generate(currentQuestion.options.length, (index) {
              final isSelected = _selectedAnswers[_currentQuestionIndex] == index;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: ElevatedButton(
                  onPressed: () => _answerQuestion(index),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: isSelected ? Colors.white : Colors.deepPurple, 
                    backgroundColor: isSelected ? Colors.deepPurple : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: const BorderSide(color: Colors.deepPurple),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: Text(currentQuestion.options[index]),
                ),
              );
            }),
            const Spacer(), // Pushes navigation to the bottom

            // Navigation Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: _currentQuestionIndex > 0 ? _goToPreviousQuestion : null,
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Previous'),
                ),
                TextButton.icon(
                  onPressed: _goToNextQuestion,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}