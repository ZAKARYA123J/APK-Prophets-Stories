import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/KidsQuizHeader.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class KidsQuizPage extends StatefulWidget {
  const KidsQuizPage({super.key});

  @override
  State<KidsQuizPage> createState() => _KidsQuizPageState();
}

class _KidsQuizPageState extends State<KidsQuizPage> {
  String? selectedAnswer;
  bool isAnswered = false;

  final String correctAnswer = "Prophet Nuh";

  final List<String> options = [
    "Prophet Adams",
    "Prophet Nuh",
    "Prophet Ibrahim",
    "Prophet Musa",
  ];

  void selectAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isAnswered = true;
    });
  }

  Color getBorderColor(String option) {
    if (!isAnswered) return Colors.grey.shade300;
    if (option == selectedAnswer && option == correctAnswer) return AppColors.greenColor;
    if (option == selectedAnswer && option != correctAnswer) return Colors.red;
    return Colors.grey.shade300;
  }

  Color getTextColor(String option) {
    if (!isAnswered) return Colors.black87;
    if (option == selectedAnswer && option == correctAnswer) return AppColors.greenColor;
    if (option == selectedAnswer && option != correctAnswer) return Colors.red;
    return Colors.black87;
  }

  Color getBackgroundColor(String option) {
    if (!isAnswered) return Colors.white;
    if (option == selectedAnswer && option == correctAnswer) return AppColors.greenColor.withOpacity(0.1);
    if (option == selectedAnswer && option != correctAnswer) return Colors.red.withOpacity(0.1);
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          KidsQuizHeader(
            coins: 0,
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const SizedBox(height: 16),

                  // 🔹 Card contenant image + question
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200, // fond gris clair
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/images/image13.png', // remplace par ton image
                            width: 48,
                            height: 48,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          "Who built the big boat (Ark)?",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 🔹 Options
                  ...options.map((option) {
                    return GestureDetector(
                      onTap: () => selectAnswer(option),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: getBackgroundColor(option),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: getBorderColor(option),
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              selectedAnswer == option
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: getBorderColor(option),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              option,
                              style: TextStyle(
                                fontSize: 15,
                                color: getTextColor(option),
                                fontWeight: selectedAnswer == option
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const Spacer(),

                  // 🔹 Bouton Next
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
          ),
        ],
      ),
    );
  }
}
