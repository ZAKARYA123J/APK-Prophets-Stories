import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class GratitudeDuaaPage extends StatelessWidget {
  const GratitudeDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleGratitude,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ اجعل قلبي شاكرًا لنِعَمك، وبارك لي فيما أعطيتني، وزدني شكرًا لك دائمًا",
              transliteration: "Allahumma aj'al qalbi shākiran li ni'amika, wa barik li fīmā a'ṭaytani, wa zidni shukran laka dā'iman.",
              translation: l10n.translationGratitudeDua,
              benefits: [
                l10n.benefitGratitude1,
                l10n.benefitGratitude2,
                l10n.benefitGratitude3,
                l10n.benefitGratitude4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}