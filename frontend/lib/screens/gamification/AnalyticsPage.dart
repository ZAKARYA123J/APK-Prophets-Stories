import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/AchievementCard.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/GamificationAnalyticsTile.dart';
import 'package:histoires_prophetes/widgets/GamificationWeeklyProgressChart.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

import 'package:histoires_prophetes/screens/gamification/ShareProgressPage.dart';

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
              title: AppLocalizations.of(context)!.analytics,
              subtitle: AppLocalizations.of(context)!.trackYourSpiritualJourney,
              onBack: () => Navigator.pop(context),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppLocalizations.of(context)!.yourWeeklySummary,
                  style: const TextStyle(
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
                children: [
                  GamificationAnalyticsTile(icon: Icons.workspace_premium, value: "2", label: AppLocalizations.of(context)!.newBadgeEarned),
                  GamificationAnalyticsTile(icon: Icons.menu_book, value: "35", label: AppLocalizations.of(context)!.versesRead),
                  GamificationAnalyticsTile(icon: Icons.monetization_on, value: "135", label: AppLocalizations.of(context)!.coinsEarned),
                  GamificationAnalyticsTile(icon: Icons.auto_awesome, value: "7", label: AppLocalizations.of(context)!.dailyReflection),
                  GamificationAnalyticsTile(icon: Icons.group, value: "3", label: AppLocalizations.of(context)!.friendsInvited),
                  GamificationAnalyticsTile(icon: Icons.local_fire_department, value: "7", label: AppLocalizations.of(context)!.currentStreak),
                ],
              ),
            ),

            const SizedBox(height: 18),
            const GamificationWeeklyProgressChart(),
            const SizedBox(height: 18),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppLocalizations.of(context)!.detailedAnalytics,
                  style: const TextStyle(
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
                children: [
                  AchievementCard(
                    icon: Icons.timer,
                    title: AppLocalizations.of(context)!.readingTime,
                    subtitle: AppLocalizations.of(context)!.totalTime,
                    rewardText: "10h 20m",
                  ),
                  AchievementCard(
                    icon: Icons.bookmark_added,
                    title: AppLocalizations.of(context)!.chaptersCompleted,
                    subtitle: AppLocalizations.of(context)!.totalChapters,
                    rewardText: "12 chapters",
                  ),
                  AchievementCard(
                    icon: Icons.local_fire_department,
                    title: AppLocalizations.of(context)!.longestStreak,
                    subtitle: AppLocalizations.of(context)!.personalRecord,
                    rewardText: "14 days",
                  ),
                  AchievementCard(
                    icon: Icons.star,
                    title: AppLocalizations.of(context)!.favoriteChapter,
                    subtitle: AppLocalizations.of(context)!.mostRead,
                    rewardText: "Al-Fatiha",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                text: AppLocalizations.of(context)!.shareMyProgress,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ShareProgressPage(),
                    ),
                  );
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
                    Text(
                      AppLocalizations.of(context)!.bestAmongYouQuote,
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      AppLocalizations.of(context)!.keepLearning,
                      style: const TextStyle(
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
