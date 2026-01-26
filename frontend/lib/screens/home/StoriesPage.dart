import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/quiz/QuizIntroPage.dart';
import 'package:histoires_prophetes/widgets/CustomCard.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class StoriesPage extends StatelessWidget {
  const StoriesPage({super.key});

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
              title: "Prophet Summary",
              subtitle: "Story of Prophet Yusuf",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            CustomCard(
              icon: Icons.auto_stories,
              title: "Story of Prophet Yusuf",
              subtitle: "The story of patience, dreams, and divine wisdom",
              onTap: () => debugPrint("Card tapped"),
            ),


            const SizedBox(height: 24),

            const Text(
              "Brief Biography",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Prophet Yusuf was the son of Prophet Yaqub, blessed with remarkable beauty and wisdom from Allah. His story is one of the most complete and beautiful narratives in the Quran, mentioned in Surah Yusuf.\n\n"
              "From his early dreams of greatness to being thrown into a well by his jealous brothers, sold into slavery, falsely accused and imprisoned, Yusuf's life was a testament to unwavering faith and patience during trials.\n\n"
              "Through divine wisdom, he rose from prisoner to the treasurer of Egypt, eventually reuniting with his family and forgiving those who wronged him. His story teaches us about patience, forgiveness, and trusting in Allah's plan.",
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),

            const SizedBox(height: 24),
            const Text(
              "Quick Facts",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("• Lineage\n  Son of Prophet Yaqub, great-grandson of Prophet Ibrahim"),
            const SizedBox(height: 4),
            const Text("• Era\n  Ancient Egypt, approximately 1800–1700 BCE"),
            const SizedBox(height: 4),
            const Text("• Main Miracle\n  Gift of interpreting dreams with divine knowledge"),

            const SizedBox(height: 24),
            const Text(
              "Key Lessons",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("• Patience and perseverance through trials and hardships"),
            const Text("• The power of forgiveness and reconciliation"),
            const Text("• Trusting in Allah's divine plan, even in darkness"),
            const Text("• Maintaining righteousness despite temptation"),
            const Text("• The importance of family bonds and unity"),

            const SizedBox(height: 32),

            CustomButton(
              text: "Read Full Story ",
              onPressed: () => debugPrint("Read Full Story"),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              OutlinedButton(
                onPressed: () => debugPrint("Related Stories"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: AppColors.yellowColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                child: const Text("Related Stories"),
              ),
              const SizedBox(width: 12),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const QuizIntroPage(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: AppColors.yellowColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                child: const Text("Take Quiz"),
              ),
            ],
          ),

          ],
        ),
      ),
    );
  }
}
