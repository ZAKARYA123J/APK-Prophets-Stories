import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class EveningDuaaPage extends StatelessWidget {
  const EveningDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleEvening,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا",
              transliteration: "Bismika Allāhumma amūtu wa ahyā",
              translation: l10n.translationEveningDua,
              benefits: [
                l10n.benefitEvening1,
                l10n.benefitEvening2,
                l10n.benefitEvening3,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
