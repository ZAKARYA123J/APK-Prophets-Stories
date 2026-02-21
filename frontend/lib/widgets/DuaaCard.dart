import 'package:flutter/material.dart';
import 'package:histoires_prophetes/models/Duaa/DuaaModel.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/duaa/AnxietyDuaaPage.dart';
import 'package:histoires_prophetes/screens/duaa/EveningDuaaPage.dart';
import 'package:histoires_prophetes/screens/duaa/ForgivenessDuaaPage.dart';
import 'package:histoires_prophetes/screens/duaa/GratitudeDuaaPage.dart';
import 'package:histoires_prophetes/screens/duaa/MorningDuaaPage.dart';
import 'package:histoires_prophetes/screens/duaa/ParentsDuaaPage.dart';
import 'package:histoires_prophetes/screens/duaa/ProtectionDuaaPage.dart';
import 'package:histoires_prophetes/screens/duaa/TravelDuaaPage.dart';



class DuaaCard extends StatelessWidget {
  final DuaaModel duaa;

  const DuaaCard({super.key, required this.duaa});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final title = duaa.getTitle(locale);
    final texte = duaa.getTexte(locale);
    return GestureDetector(
      onTap: () {
        final Map<String, Widget Function()> categoryPages = {
          "Morning": () => MorningDuaaPage(),
          "Evening": () => EveningDuaaPage(),
          "Protection": () => ProtectionDuaaPage(),
          "Gratitude": () => GratitudeDuaaPage(),
          "Forgiveness": () => ForgivenessDuaaPage(),
          "Parents": () => ParentsDuaaPage(),
          "Anxiety": () => AnxietyDuaaPage(),
          "Travel": () => TravelDuaaPage(),
        };

        if (categoryPages.containsKey(duaa.categoryKey)) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => categoryPages[duaa.categoryKey]!()),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.greenColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.shield, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    texte,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
