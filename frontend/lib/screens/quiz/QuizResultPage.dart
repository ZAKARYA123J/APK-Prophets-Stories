import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/QuizResultCard.dart';

class QuizResultPage extends StatelessWidget {
  const QuizResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(
                title: AppLocalizations.of(context)!.quizResults,
                subtitle: "",
                onBack: () => Navigator.pop(context),
              ),
              const SizedBox(height: 24),

              QuizResultCard(),
              const SizedBox(height: 24),

              Text(
                AppLocalizations.of(context)!.reviewIncorrectAnswers,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Which prophet was swallowed by a big fish?",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const SizedBox(height: 12),

                    const Text(
                      "Your answer: Musa (AS)",
                      style: TextStyle(color: Colors.red, fontSize: 14),
                    ),
                    const SizedBox(height: 8),

                    const Text(
                      "Correct answer: Yunus (AS)",
                      style: TextStyle(color: AppColors.greenColor, fontSize: 14),
                    ),
                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFDF6EC),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "Prophet Yunus (AS) was swallowed by a large fish after leaving his people in distress. Inside the fish he repented sincerely to Allah, was forgiven, and then delivered safely. The incident is a lesson about patience, repentance, and trusting Allah’s plan.",
                        style: TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              )
              ,
              const SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton(
                    onPressed: () => debugPrint("Retry All Quiz"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: AppColors.yellowColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    child: Text(AppLocalizations.of(context)!.retryAllQuiz),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: () => debugPrint("Retry Wrong Only"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: AppColors.yellowColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    ),
                    child: Text(AppLocalizations.of(context)!.retryWrongOnly),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
