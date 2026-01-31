import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class TravelDuaaPage extends StatelessWidget {
  const TravelDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Duaa of travel",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ اجعل هذا السفر خيرًا لنا، وبارك لنا فيه، واحفظنا فيه من كل سوء",
              transliteration: "Allahumma aj’al hadha as-safar khayran lana, wa barik lana fihi, wa ihfazna fihi min kulli su’.",
              translation: "O Allah, make this journey good for us, bless it for us, and protect us in it from all harm.",
              benefits: const [
                "Ensures safe travel",
                "Acknowledges Allah’s blessings",
                "Protection during journey",
                "Recommended when boarding transport",
              ],
            ),
          ),
        ],
      ),
    );
  }
}
