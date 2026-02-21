import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ForgivenessDuaaPage extends StatelessWidget {
  const ForgivenessDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleForgiveness,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: DuaaDetail(
              arabic: "أَسْتَغْفِرُ اللهَ الْعَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ وَأَتُوبُ إِلَيْهِ",
              transliteration: "Astaghfirullāh al-‘Aẓīm alladhī lā ilāha illā huwa-l-Ḥayyul-Qayyūmu wa atūbu ilayh",
              translation: l10n.translationForgivenessDua,
              benefits: [
                l10n.benefitForgiveness1,
                l10n.benefitForgiveness2,
                l10n.benefitForgiveness3,
                l10n.benefitForgiveness4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}