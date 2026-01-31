import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class AnxietyDuaaPage extends StatelessWidget {
  const AnxietyDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Dua for anxiety & stress",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الهَمِّ وَالحَزَنِ وَالعَجْزِ وَالكَسَلِ",
              transliteration: "Allāhumma innī a‘ūdhu bika minal-hammi wal-ḥazani wal-‘ajzi wal-kasal",
              translation: "O Allah, I seek refuge in You from anxiety, grief, helplessness, and laziness.",
              benefits: const [
                "Relieves stress and worry",
                "Brings peace to the heart",
                "Helps overcome difficulties",
                "Provides spiritual strength",
              ],
            ),
          ),
        ],
      ),
    );
  }
}