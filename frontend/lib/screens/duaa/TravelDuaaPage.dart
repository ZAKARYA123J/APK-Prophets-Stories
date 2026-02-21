import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class TravelDuaaPage extends StatelessWidget {
  const TravelDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleTravel,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ اجعل هذا السفر خيرًا لنا، وبارك لنا فيه، واحفظنا فيه من كل سوء",
              transliteration: "Allahumma aj’al hadha as-safar khayran lana, wa barik lana fihi, wa ihfazna fihi min kulli su’.",
              translation: l10n.translationTravelDua,
              benefits: [
                l10n.benefitTravel1,
                l10n.benefitTravel2,
                l10n.benefitTravel3,
                l10n.benefitTravel4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
