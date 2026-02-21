import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class QuizQuestionPage extends StatefulWidget {
  const QuizQuestionPage({super.key});

  @override
  State<QuizQuestionPage> createState() => _QuizQuestionPageState();
}

class _QuizQuestionPageState extends State<QuizQuestionPage> {
  String? selectedAnswer;
  bool isAnswered = false;

  String correctAnswer(BuildContext context) =>
      AppLocalizations.of(context)!.optionAdamAs;

  List<String> options(BuildContext context) => [
        AppLocalizations.of(context)!.optionNuhAs,
        AppLocalizations.of(context)!.optionAdamAs,
        AppLocalizations.of(context)!.optionIbrahimAs,
        AppLocalizations.of(context)!.optionMusaAs,
      ];

  void selectAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isAnswered = true;
    });
  }

  Color getBorderColor(String option, String correct) {
    if (!isAnswered) return Colors.grey.shade300;
    if (option == selectedAnswer && option == correct) return AppColors.greenColor;
    if (option == selectedAnswer && option != correct) return Colors.red;
    return Colors.grey.shade300;
  }

  Color getTextColor(String option, String correct) {
    if (!isAnswered) return Colors.black87;
    if (option == selectedAnswer && option == correct) return AppColors.greenColor;
    if (option == selectedAnswer && option != correct) return Colors.red;
    return Colors.black87;
  }

  Color getBackgroundColor(String option, String correct) {
    if (!isAnswered) return Colors.white;
    if (option == selectedAnswer && option == correct) return AppColors.greenColor.withOpacity(0.1);
    if (option == selectedAnswer && option != correct) return Colors.red.withOpacity(0.1);
    return Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    final opts = options(context);
    final correct = correctAnswer(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: AppLocalizations.of(context)!.quiz,
              subtitle: "",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            Text(
              AppLocalizations.of(context)!.firstProphetQuestion,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            ...opts.map((option) {
              return GestureDetector(
                onTap: () => selectAnswer(option),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: getBackgroundColor(option, correct),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: getBorderColor(option, correct),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        selectedAnswer == option ? Icons.radio_button_checked : Icons.radio_button_off,
                        color: getBorderColor(option, correct),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        option,
                        style: TextStyle(
                          fontSize: 15,
                          color: getTextColor(option, correct),
                          fontWeight: selectedAnswer == option ? FontWeight.bold : FontWeight.normal,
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
                  text: AppLocalizations.of(context)!.nextQuestion,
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
