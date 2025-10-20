// lib/screens/review_screen.dart

import 'package:flutter/material.dart';
import '../questions.dart';

class ReviewScreen extends StatelessWidget {
  final Map<int, int> selectedAnswers;

  const ReviewScreen({super.key, required this.selectedAnswers});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Review Answers'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: questions.length,
        itemBuilder: (context, index) {
          final question = questions[index];
          final selectedOptionIndex = selectedAnswers[index];
          final correctOptionIndex = question.correctAnswerIndex;
          final isCorrect = selectedOptionIndex == correctOptionIndex;

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${index + 1}. ${question.questionText}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Display options and highlight them
                  ...List.generate(question.options.length, (optionIndex) {
                    Widget? trailingIcon;
                    Color tileColor = Colors.transparent;

                    if (optionIndex == correctOptionIndex) {
                      // This is the correct answer
                      tileColor = Colors.green.shade100;
                      trailingIcon = const Icon(Icons.check_circle, color: Colors.green);
                    } else if (optionIndex == selectedOptionIndex) {
                      // This was the user's incorrect answer
                      tileColor = Colors.red.shade100;
                       trailingIcon = const Icon(Icons.cancel, color: Colors.red);
                    }

                    return Container(
                       margin: const EdgeInsets.symmetric(vertical: 4),
                       decoration: BoxDecoration(
                         color: tileColor,
                         borderRadius: BorderRadius.circular(8),
                       ),
                       child: ListTile(
                         title: Text(question.options[optionIndex]),
                         trailing: trailingIcon,
                       ),
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}