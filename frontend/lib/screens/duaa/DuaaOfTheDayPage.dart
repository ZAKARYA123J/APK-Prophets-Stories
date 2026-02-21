import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class DuaaOfTheDayPage extends StatelessWidget {
  const DuaaOfTheDayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: AppLocalizations.of(context)!.duaOfTheDay,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعُقُو وَالْعَافِيَةَ",
              transliteration: "Allāhummā innī as'aluka al-'afwa wal-'āfiyah",
              translation: "O Allah, I ask You for forgiveness and well-being.",
              benefits: [
                AppLocalizations.of(context)!.benefitForgivenessHealth,
                AppLocalizations.of(context)!.benefitSpiritualPhysical,
                AppLocalizations.of(context)!.benefitRecitedAnytime,
              ],
            ),
          ),
        ],
      ),
    );
  }
}