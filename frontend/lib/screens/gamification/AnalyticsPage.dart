import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/AchievementCard.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/GamificationAnalyticsTile.dart';
import 'package:histoires_prophetes/widgets/GamificationWeeklyProgressChart.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Header(
              title: "Analytics",
              subtitle: "Track your spiritual journey",
              onBack: () => Navigator.pop(context),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Your weekly summary",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: GridView.count(
                crossAxisCount: 3,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.8,
                children: const [
                  GamificationAnalyticsTile(icon: Icons.workspace_premium, value: "2", label: "New Badge Earned"),
                  GamificationAnalyticsTile(icon: Icons.menu_book, value: "35", label: "Verses Read"),
                  GamificationAnalyticsTile(icon: Icons.monetization_on, value: "135", label: "Coins Earned"),
                  GamificationAnalyticsTile(icon: Icons.auto_awesome, value: "7", label: "Daily Reflection"),
                  GamificationAnalyticsTile(icon: Icons.group, value: "3", label: "Friends Invited"),
                  GamificationAnalyticsTile(icon: Icons.local_fire_department, value: "7", label: "Current Streak"),
                ],
              ),
            ),

            const SizedBox(height: 18),
            const GamificationWeeklyProgressChart(),
            const SizedBox(height: 18),


            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Detailed Analytics",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: const [
                  AchievementCard(
                    icon: Icons.timer,
                    title: "Reading Time",
                    subtitle: "Total time ",
                    rewardText: "10h 20m",
                  ),
                  AchievementCard(
                    icon: Icons.bookmark_added,
                    title: "Chapters Completed",
                    subtitle: "Total chapters ",
                    rewardText: "12 chapters",
                  ),
                  AchievementCard(
                    icon: Icons.local_fire_department,
                    title: "Longest Streak",
                    subtitle: "Personal record",
                    rewardText: "14 days",
                  ),
                  AchievementCard(
                    icon: Icons.star,
                    title: "Favorite Chapter",
                    subtitle: "Most read ",
                    rewardText: "Al-Fatiha",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                text: "Share My Progress",
                onPressed: () {
                  // 👉 Action à définir (ex: partage, navigation, snackbar)
                },
              ),
            ),

            const SizedBox(height: 18),

            Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
  child: Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
    decoration: BoxDecoration(
      color: AppColors.greenColor,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: const Icon(
            Icons.menu_book,
            color: AppColors.greenColor,
            size: 32,
          ),
        ),

        const SizedBox(height: 12),

        const Text(
          "The best among you are those who learn the Quran and teach it.",
          style: TextStyle(
            fontSize: 15,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 6),

        const Text(
          "Keep learning",
          style: TextStyle(
            fontSize: 14,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  ),
),




          ],
        ),
      ),
    );
  }
}
