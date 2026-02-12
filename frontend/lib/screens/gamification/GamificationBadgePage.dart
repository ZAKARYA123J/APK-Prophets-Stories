import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/GamificationChallengeHeader.dart';

class GamificationBadgePage extends StatelessWidget {
  const GamificationBadgePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GamificationChallengeHeader(
        title: "My Badges",
        subtitle: "Unlock symbolic badges reflecting spiritual progress",
        coins: 100,
        onBack: () => Navigator.pop(context),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75, 
          children: const [
            BadgeCard(
              icon: Icons.school,
              title: "Learner",
              description: "Complete 5 quizzes and read 10 surahs",
              multiplier: "Multiplier : ×20",
            ),
            BadgeCard(
              icon: Icons.book,
              title: "Spiritual constant",
              description:
                  "Complete your first reading or listening to the Quran",
              multiplier: "Multiplier : ×20",
            ),
            BadgeCard(
              icon: Icons.share,
              title: "Ambassador",
              description: "Earn 85 coins by sharing content.",
              multiplier: "Multiplier : ×20",
            ),
            BadgeCard(
              icon: Icons.wb_sunny,
              title: "Daily Reflections",
              description: "Complete daily reflections for 7 days",
              multiplier: "Multiplier : ×20",
            ),
          ],
        ),
      ),
    );
  }
}

class BadgeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String multiplier;

  const BadgeCard({
    Key? key,
    required this.icon,
    required this.title,
    required this.description,
    required this.multiplier,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: AppColors.greenColor,
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icône
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.greenColor,
              child: Icon(
                icon,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),

            // Titre
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.yellowColor,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              description,
              textAlign: TextAlign.center,
              maxLines: 3, 
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 18),

            Text(
              multiplier,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.greenColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
