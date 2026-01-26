import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/quiz/QuizQuestionPage.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/CustomCard.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class QuizIntroPage extends StatelessWidget {
  const QuizIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: "Prophet Yusuf Quiz",
              subtitle: "Test your knowledge",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            const CustomCard(
              icon: Icons.quiz,
              title: "Prophet Yusuf Quiz",
              subtitle: "Test your knowledge about the story of Prophet Yusuf",
            ),
            const SizedBox(height: 24),

           const Text(
              "Quiz Information",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  const Icon(Icons.list_alt, color: AppColors.greenColor, size: 28),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Questions",
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("10 multiple-choice questions",
                            style: TextStyle(fontSize: 13, color: Colors.black54)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  const Icon(Icons.timer, color: AppColors.greenColor, size: 28),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Duration",
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("60 seconds per question",
                            style: TextStyle(fontSize: 13, color: Colors.black54)),
                      ],
                    ),
                  ),
                ],
              ),
            ),


            const SizedBox(height: 32),

            CustomButton(
              text: "Start Quiz →",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QuizQuestionPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
