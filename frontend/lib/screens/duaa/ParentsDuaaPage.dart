import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ParentsDuaaPage extends StatelessWidget {
  const ParentsDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleParents,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "رَبَّ ارْحَمْهُمَا كَمَا رَبِّيَانِي صَغِيرًا",
              transliteration: "Rabbi irhamhumā kamā rabbayānī ṣaghīrā",
              translation: l10n.translationParentsDua,
              benefits: [
                l10n.benefitParents1,
                l10n.benefitParents2,
                l10n.benefitParents3,
                l10n.benefitParents4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
