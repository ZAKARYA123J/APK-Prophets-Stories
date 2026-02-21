import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class MorningDuaaPage extends StatelessWidget {
  const MorningDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleMorning,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "الخمْدُ لِلَّهِ الَّذِي أَخْتِناا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ",
              transliteration: "Alhamdu lillāh-illadhī aḥyānā baʿda mā amātanā wa ilaḥyin-nushūr",
              translation: l10n.translationMorningDua,
              benefits: [
                l10n.benefitMorning1,
                l10n.benefitMorning2,
                l10n.benefitMorning3,
                l10n.benefitMorning4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
