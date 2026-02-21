import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/GamificationBadgeCard.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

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
              title: AppLocalizations.of(context)!.badgesAndLevels,
              subtitle: AppLocalizations.of(context)!.yourAchievements,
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
                      children: [
                        Text(
                          AppLocalizations.of(context)!.levelApprenticeReader,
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
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    AppLocalizations.of(context)!.collectBadgesAsYouGrow,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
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
                      children: [
                        const Icon(
                          Icons.emoji_events,
                          size: 18,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          AppLocalizations.of(context)!.ofNUnlockedM(2, 8),
                          style: const TextStyle(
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
                  children: [
                    GamificationBadgeCard(
                      icon: Icons.eco,
                      title: AppLocalizations.of(context)!.beginnerBadge,
                      subtitle: AppLocalizations.of(context)!.firstQuranStoryRead,
                      date: "10 Nov 2025",
                      isUnlocked: true,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.school,
                      title: AppLocalizations.of(context)!.learnerBadge,
                      subtitle: AppLocalizations.of(context)!.storiesCompleted10,
                      date: "15 Nov 2025",
                      isUnlocked: true,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.group_add,
                      title: AppLocalizations.of(context)!.ambassadorBadge,
                      subtitle: AppLocalizations.of(context)!.invite3FriendsDesc,
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.self_improvement,
                      title: AppLocalizations.of(context)!.steadySeekerBadge,
                      subtitle: AppLocalizations.of(context)!.daysOfDailyReflection7,
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.self_improvement,
                      title: AppLocalizations.of(context)!.devotedReaderBadge,
                      subtitle: AppLocalizations.of(context)!.daysOfDailyReflection14,
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.self_improvement,
                      title: AppLocalizations.of(context)!.spiritualPathfinderBadge,
                      subtitle: AppLocalizations.of(context)!.daysOfDailyReflection21,
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.brightness_2,
                      title: AppLocalizations.of(context)!.moonlightStreakBadge,
                      subtitle: AppLocalizations.of(context)!.thirtyDayStreak,
                      isUnlocked: false,
                    ),
                    GamificationBadgeCard(
                      icon: Icons.auto_stories,
                      title: AppLocalizations.of(context)!.illuminatedPathBadge,
                      subtitle: AppLocalizations.of(context)!.quranMastery,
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
