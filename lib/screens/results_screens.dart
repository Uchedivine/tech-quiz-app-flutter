// lib/screens/results_screen.dart

import 'package:flutter/material.dart';
import '../questions.dart';
import 'review_screen.dart';

class ResultsScreen extends StatelessWidget {
  final Map<int, int> selectedAnswers;

  const ResultsScreen({super.key, required this.selectedAnswers});

  int _calculateScore() {
    int score = 0;
    selectedAnswers.forEach((questionIndex, selectedOptionIndex) {
      if (questions[questionIndex].correctAnswerIndex == selectedOptionIndex) {
        score++;
      }
    });
    return score;
  }

  @override
  Widget build(BuildContext context) {
    final score = _calculateScore();
    final totalQuestions = questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        backgroundColor: Colors.deepPurple,
        automaticallyImplyLeading: false, // Removes back button
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Congratulations! 🎉',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            Text(
              'You scored',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              '$score / $totalQuestions',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              icon: const Icon(Icons.reviews),
              label: const Text('Review Answers'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReviewScreen(
                      selectedAnswers: selectedAnswers,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            TextButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Take Again'),
              onPressed: () {
                // Navigate back to the very first screen (home screen)
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            )
          ],
        ),
      ),
    );
  }
}