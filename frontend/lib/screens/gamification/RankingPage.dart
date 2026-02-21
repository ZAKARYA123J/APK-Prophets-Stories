import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/GamificationTopLearnerCard.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class RankingPage extends StatefulWidget {
  const RankingPage({super.key});

  @override
  State<RankingPage> createState() => _RankingPageState();
}

class _RankingPageState extends State<RankingPage> {
  String selected = "Global";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView( // ← rend la page scrollable
        child: Column(
          children: [
            Header(
              title: AppLocalizations.of(context)!.ranking,
              subtitle: AppLocalizations.of(context)!.continueLearningToClimb,
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 24),

            /// Boutons de filtre
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildFilterButton(context, "Country", AppLocalizations.of(context)!.country, Icons.location_on),
                    _buildFilterButton(context, "Global", AppLocalizations.of(context)!.global, Icons.public),
                    _buildFilterButton(context, "Friends", AppLocalizations.of(context)!.friends, Icons.group),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Carte beige pour top 3
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFDF6EC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: const [
                  GamificationTopLearnerCard(
                    name: "Zainab F.",
                    country: "Morocco",
                    points: 3500,
                    rank: 1,
                    avatarUrl: "",
                  ),
                  GamificationTopLearnerCard(
                    name: "Amir H.",
                    country: "Morocco",
                    points: 3300,
                    rank: 2,
                    avatarUrl: "",
                  ),
                  GamificationTopLearnerCard(
                    name: "Nizar G.",
                    country: "Morocco",
                    points: 3200,
                    rank: 3,
                    avatarUrl: "",
                  ),
                ],
              ),
            ),

            /// Rangs suivants
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: const GamificationTopLearnerCard(
                name: "Anas G.",
                country: "Morocco",
                points: 3000,
                rank: 4,
                avatarUrl: "",
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: const GamificationTopLearnerCard(
                name: "Anas G.",
                country: "Morocco",
                points: 2900,
                rank: 5,
                avatarUrl: "",
              ),
            ),

            const SizedBox(height: 14), 
            if (selected == "Friends") ...[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.greenColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: const [
                      Icon(Icons.groups, color: Colors.white, size: 36),
                      SizedBox(height: 12),
                      Text(
                        "You invited 7 friends",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 6),
                      Text(
                        "Invite more friends to join your spiritual journey.",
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
            const SizedBox(height: 32), 
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(BuildContext context, String value, String label, IconData icon) {
    final bool isActive = selected == value;
    final Color bgColor = isActive ? AppColors.greenColor : Colors.white;
    final Color textColor = isActive ? Colors.white : Colors.black;
    final Color iconColor = isActive ? Colors.white : Colors.black;

    return GestureDetector(
      onTap: () {
        setState(() {
          selected = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: textColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
