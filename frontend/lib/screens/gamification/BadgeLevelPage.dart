import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/GamificationBadgeCard.dart';
import 'package:histoires_prophetes/widgets/header.dart';

class BadgeLevelPage extends StatelessWidget {
  const BadgeLevelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, 
          children: [
            Header(
              title: "Badges & Levels",
              subtitle: "Your achievements",
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 32),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33000000),
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Level 2 – Apprentice Reader",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.greenColor,
                          ),
                        ),
                        Text(
                          "50/200",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.yellowColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 50 / 200,
                        minHeight: 12,
                        backgroundColor: Colors.grey[300],
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.yellowColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Collect badges as you grow in knowledge",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.greenColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.emoji_events,
                          size: 18,
                          color: Colors.white,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "2 of 8 unlocked",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity, 
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  shrinkWrap: true, 
                  physics: const NeverScrollableScrollPhysics(), 
                  children: const [
                    GamificationBadgeCard(
                      icon: Icons.eco,
                      title: "Beginner",
                      subtitle: "First Quran story read",
                      date: "10 Nov 2025",
                      isUnlocked: true,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.school,
                      title: "Learner",
                      subtitle: "10 stories completed",
                      date: "15 Nov 2025",
                      isUnlocked: true,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.group_add,
                      title: "Ambassador",
                      subtitle: "Invite 3 Friends",
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.self_improvement,
                      title: "Steady Seeker",
                      subtitle: "7 days of daily reflection",
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.self_improvement,
                      title: "Devoted Reader",
                      subtitle: "14 days of daily reflection",
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.self_improvement,
                      title: "Spiritual Pathfinder",
                      subtitle: "21 days of daily reflection",
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.brightness_2,
                      title: "Moonlight Streak",
                      subtitle: "30-Day Streak",
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.auto_stories,
                      title: "Illuminated Path",
                      subtitle: "Qur'an Mastery",
                      isUnlocked: false,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
