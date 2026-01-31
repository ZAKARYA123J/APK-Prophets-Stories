import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class GratitudeDuaaPage extends StatelessWidget {
  const GratitudeDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Dua for gratitude",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ اجعل قلبي شاكرًا لنِعَمك، وبارك لي فيما أعطيتني، وزدني شكرًا لك دائمًا",
              transliteration: "Allahumma aj‘al qalbi shākiran li ni‘amika, wa barik li fīmā a‘ṭaytani, wa zidni shukran laka dā’iman.",
              translation: "O Allah, make my heart grateful for Your blessings, bless for me what You have given me, and increase me in constant gratitude to You.",
              benefits: const [
                "Cultivates a grateful heart",
                "Increases blessings",
                "Brings contentment",
                "Pleases Allah",
              ],
            ),
          ),
        ],
      ),
    );
  }
}