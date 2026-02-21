import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/gamification/AnalyticsPage.dart';
import 'package:histoires_prophetes/screens/gamification/BadgeLevelPage.dart';
import 'package:histoires_prophetes/screens/gamification/DailyRefelectionPage.dart';
import 'package:histoires_prophetes/screens/gamification/GamificationStorePage.dart';
import 'package:histoires_prophetes/screens/gamification/InviteFriendsPage.dart';
import 'package:histoires_prophetes/screens/gamification/RankingPage.dart';
import 'package:histoires_prophetes/widgets/GamificationDailyReflectionCard.dart';
import 'package:histoires_prophetes/widgets/GamificationMainHeader.dart';
import 'package:histoires_prophetes/widgets/GamificationMenuCard.dart';
import 'package:histoires_prophetes/widgets/InviteFriendsCard.dart';

class GamificationScreen extends StatelessWidget {
  const GamificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            GamificationMainHeader(
              onBack: () => Navigator.pop(context),
              title: l10n.yourSpiritualProgress,
              subtitle: l10n.keepLearningAndEarningRewards,
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    transform: GradientRotation(261.3 * 3.1416 / 180),
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFFFFF0CC),
                    ],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x66000000),
                      offset: Offset(1, 0.3),
                      blurRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.yellowColor,
                      ),
                      child: const Icon(
                        Icons.attach_money,
                        size: 32,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "135",
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.yourCurrentBalance,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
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
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center, 
      children: [
        Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.greenColor,
          ),
          padding: const EdgeInsets.all(8),
          child: const Icon(
            Icons.emoji_events,
            color: Colors.white,
            size: 24,
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.levelApprenticeReader,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.coinsToNextLevel("50", "200"),
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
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
      ],
    ),
  ),
  
),
const SizedBox(height: 32),
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: GamificationDailyReflectionCard(
    onTap: () { Navigator.push(context, MaterialPageRoute(builder: (_) => DailyReflectionPage()));
    },
  ),
),
const SizedBox(height: 32),
Padding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  child: Column(
    children: [
      GamificationMenuCard(
        icon: Icons.leaderboard,
        title: l10n.ranking,
        subtitle: l10n.compareYourProgress,
        onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (_) => RankingPage()));
        },
      ),
      GamificationMenuCard(
        icon: Icons.military_tech,
        title: l10n.badgesAndLevels,
        subtitle: l10n.yourAchievements,
        onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (_) => BadgeLevelPage()));
        },
      ),
      GamificationMenuCard(
        icon: Icons.shopping_bag,
        title: l10n.spiritualShop,
        subtitle: l10n.beautifyYourProfile,
        onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (_) => GamificationStorePage()));
        },
      ),
      GamificationMenuCard(
        icon: Icons.analytics,
        title: l10n.analytics,
        subtitle: l10n.trackYourSpiritualJourney,
        onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (_) => AnalyticsPage()));
        },
      ),

      const SizedBox(height: 32),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: InviteFriendsCard(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => InviteFriendsPage()));
          },
        ),
      ),

    ],
  ),
),


          ],
        ),
      ),
    );
  }
}
