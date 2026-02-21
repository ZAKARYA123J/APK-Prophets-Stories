import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class AnxietyDuaaPage extends StatelessWidget {
  const AnxietyDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleAnxiety,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الهَمِّ وَالحَزَنِ وَالعَجْزِ وَالكَسَلِ",
              transliteration: "Allāhumma innī a‘ūdhu bika minal-hammi wal-ḥazani wal-‘ajzi wal-kasal",
              translation: l10n.translationAnxietyDua,
              benefits: [
                l10n.benefitAnxiety1,
                l10n.benefitAnxiety2,
                l10n.benefitAnxiety3,
                l10n.benefitAnxiety4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}