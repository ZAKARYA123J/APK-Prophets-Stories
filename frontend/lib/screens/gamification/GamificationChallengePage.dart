import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/GamificationChallengeHeader.dart';
import 'package:histoires_prophetes/widgets/GamificationChallengeCard.dart';
import 'package:histoires_prophetes/widgets/GamificationHijriDialog.dart';
import 'package:histoires_prophetes/widgets/GamificationJumuahDialog.dart';
import 'package:histoires_prophetes/widgets/GamificationProphetDialog.dart';
import 'package:histoires_prophetes/widgets/GamificationRamdanDialog.dart';
import 'package:histoires_prophetes/widgets/GamificationSpreadLightDialog.dart';

class GamificationChallengePage extends StatefulWidget {
  const GamificationChallengePage({super.key});

  @override
  State<GamificationChallengePage> createState() => _GamificationChallengePageState();
}

class _GamificationChallengePageState extends State<GamificationChallengePage> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> allChallenges = [
    {
      "icon": Icons.nightlight_round,
      "title": "Ramadan Reflection",
      "duration": "30 days",
      "description": "Make Quran recitation part of your daily Ramadan routine",
      "reward": "+20 coins/day + Ramadan Heart Badge",
      "buttonText": "See my progress",
      "buttonColor": AppColors.yellowColor,
      "buttonTextColor": AppColors.greenColor,
    },
    {
      "icon": Icons.book,
      "title": "Week of the Prophets",
      "duration": "7 days",
      "description": "7 days of lessons and quizzes on a Prophet’s life",
      "reward": "Double coins for daily quiz wins",
      "buttonText": "Start",
      "buttonColor": AppColors.greenColor,
      "buttonTextColor": Colors.white,
    },
    {
      "icon": Icons.mosque,
      "title": "Jumu’ah Reflections",
      "duration": "Every Friday",
      "description": "Share on Friday and earn rewards",
      "reward": "+15 bonus coins + Soul Illuminator Badge",
      "buttonText": "See my progress",
      "buttonColor": AppColors.yellowColor,
      "buttonTextColor": AppColors.greenColor,
    },
    {
      "icon": Icons.calendar_month,
      "title": "Hijri Spiritual Reset",
      "duration": "1 Muharram",
      "description": "Begin the Hijri year with faith goals and a guided spiritual path",
      "reward": "+15 bonus coins + New Year of Intentions Badge",
      "buttonText": "Start",
      "buttonColor": AppColors.greenColor,
      "buttonTextColor": Colors.white,
    },
    {
      "icon": Icons.lightbulb,
      "title": "Spread the Light Program",
      "duration": "Permanent",
      "description": "Invite friends to join the app and help spread beneficial knowledge",
      "reward": "+10 coins/friend + Bearer of Light Badge worth 85 coins",
      "buttonText": "See my progress",
      "buttonColor": AppColors.yellowColor,
      "buttonTextColor": AppColors.greenColor,
    },
  ];

  // ✅ Séparation des challenges par état
  List<Map<String, dynamic>> get inProgressChallenges => [
        allChallenges[0], // Ramadan Reflection
        allChallenges[2], // Jumu’ah Reflections
        allChallenges[4], // Spread the Light Program
      ];

  List<Map<String, dynamic>> get futureChallenges => [
        allChallenges[1], // Week of the Prophets
        allChallenges[3], // Hijri Spiritual Reset
      ];

  final List<Map<String, dynamic>> tabs = [
    {"label": "All", "icon": Icons.list},
    {"label": "In Progress", "icon": Icons.timelapse},
    {"label": "Future", "icon": Icons.star},
  ];

  @override
  Widget build(BuildContext context) {
    // ✅ Choisir la liste selon l’onglet
    List<Map<String, dynamic>> displayedChallenges;
    if (selectedIndex == 0) {
      displayedChallenges = allChallenges;
    } else if (selectedIndex == 1) {
      displayedChallenges = inProgressChallenges;
    } else {
      displayedChallenges = futureChallenges;
    }

    return Scaffold(
      appBar: GamificationChallengeHeader(
        title: "Daily Reflection",
        subtitle: "Take Part in Good Deeds & Be Rewarded",
        coins: 100,
        onBack: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),

          // ✅ Barre des onglets
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300, width: 1.5),
            ),
            child: Row(
              children: List.generate(tabs.length, (index) {
                final isSelected = selectedIndex == index;
                final tab = tabs[index];

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.greenColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            tab["icon"],
                            size: 18,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            tab["label"],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 16),

          // ✅ Liste des challenges affichés selon l’onglet
          Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: displayedChallenges.length,
            itemBuilder: (context, index) {
              final challenge = displayedChallenges[index];

              return GamificationChallengeCard(
                icon: challenge["icon"],
                title: challenge["title"],
                duration: challenge["duration"],
                description: challenge["description"],
                reward: challenge["reward"],
                buttonText: challenge["buttonText"],
                buttonColor: challenge["buttonColor"],
                buttonTextColor: challenge["buttonTextColor"],
                onPressed: () {
                  if (challenge["title"] == "Ramadan Reflection") {
                  showDialog( context: context, builder: (context) => const GamificationRamadanDialog(), );
                  } else if (challenge["title"] == "Week of the Prophets") {
                    showDialog( context: context, builder: (context) => const GamificationProphetDialog(), );
                  } else if (challenge["title"] == "Jumu’ah Reflections") {
                    showDialog( context: context, builder: (context) => const GamificationJumuahDialog(), );
                  } else if (challenge["title"] == "Hijri Spiritual Reset") {
                    showDialog( context: context, builder: (context) => const GamificationHijriDialog(), );
                  } else if (challenge["title"] == "Spread the Light Program") {
                     showDialog( context: context, builder: (context) => const GamificationSpreadLightDialog(), );
                  }
                },
              );
            },
          ),
        ),

        ],
      ),
    );
  }
}
