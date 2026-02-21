import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/gamification/EarnCoinsPage.dart';
import 'package:histoires_prophetes/screens/gamification/GamificationChallengePage.dart';
import 'package:histoires_prophetes/widgets/AchievementCard.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class DailyReflectionPage extends StatelessWidget {
  const DailyReflectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Header(
              title: AppLocalizations.of(context)!.dailyReflection,
              subtitle: AppLocalizations.of(context)!.quickReflectionForSpiritualGrowth,
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 32),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.greenColor,
                  borderRadius: BorderRadius.circular(12),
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
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                      ),
                      child: const Icon(
                        Icons.menu_book,
                        color: AppColors.yellowColor,
                        size: 28,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      AppLocalizations.of(context)!.dailyReflection,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      "2/5",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: 2 / 5,
                        minHeight: 12,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.yellowColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // ✅ CORRIGÉ : navigation directe
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EarnCoinsPage(),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.yellowColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      icon: const Icon(
                        Icons.workspace_premium,
                        color: Colors.white,
                        size: 20,
                      ),
                      label: const Text(
                        "+10 coins to earn",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    CustomButton(
                      text: "Continue Your Journey",
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ✅ CORRIGÉ : GestureDetector manquant
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const EarnCoinsPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Earn more coins",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GamificationChallengePage(),
                        ),
                      );
                    },
                    child: const Text(
                      "View All",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.yellowColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  AchievementCard(
                    icon: Icons.menu_book,
                    title: "Read a Story",
                    subtitle: "Complete a full prophet story",
                    rewardText: "+6 coins",
                    onTap: () {},
                  ),
                  AchievementCard(
                    icon: Icons.quiz,
                    title: "Complete a Quiz",
                    subtitle: "Test your knowledge",
                    rewardText: "+12 coins",
                    onTap: () {},
                  ),
                  AchievementCard(
                    icon: Icons.share,
                    title: "Share a Verse",
                    subtitle: "Share wisdom with others",
                    rewardText: "+10 coins",
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Your Analytics",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AchievementCard(
                    icon: Icons.local_fire_department,
                    title: "Active Days",
                    subtitle: "Ongoing Streak",
                    rewardText: "7 days",
                    onTap: () {},
                  ),
                  AchievementCard(
                    icon: Icons.self_improvement,
                    title: "Reflections Done",
                    subtitle: "Total Reflections",
                    rewardText: "15 reflections",
                    onTap: () {},
                  ),
                  AchievementCard(
                    icon: Icons.menu_book,
                    title: "Chapters Completed",
                    subtitle: "This Week's Progress",
                    rewardText: "10 chapters",
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
