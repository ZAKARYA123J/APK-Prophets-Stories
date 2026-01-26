import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class QuizQuestionPage extends StatefulWidget {
  const QuizQuestionPage({super.key});

  @override
  State<QuizQuestionPage> createState() => _QuizQuestionPageState();
}

class _QuizQuestionPageState extends State<QuizQuestionPage> {
  String? selectedAnswer;

  final List<String> options = [
    "Nuh (AS)",
    "Adam (AS)",
    "Ibrahim (AS)",
    "Musa (AS)",
  ];

  void selectAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: "Quiz",
              subtitle: "",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            const Text(
              "who was the first prophet allah created",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            ...options.map((option) {
              final isSelected = selectedAnswer == option;
              return GestureDetector(
                onTap: () => selectAnswer(option),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.greenColor.withOpacity(0.1) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.greenColor : Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                        color: isSelected ? AppColors.greenColor : Colors.grey,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        option,
                        style: TextStyle(
                          fontSize: 15,
                          color: isSelected ? AppColors.greenColor : Colors.black87,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),

            Opacity(
              opacity: selectedAnswer != null ? 1 : 0.4,
              child: AbsorbPointer(
                absorbing: selectedAnswer == null,
                child: CustomButton(
                  text: "Next Question →",
                  onPressed: () {
                    debugPrint("Answer selected: $selectedAnswer");
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
