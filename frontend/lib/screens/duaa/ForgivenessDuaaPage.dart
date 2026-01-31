import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ForgivenessDuaaPage extends StatelessWidget {
  const ForgivenessDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Dua for forgiveness",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: DuaaDetail(
              arabic: "أَسْتَغْفِرُ اللهَ الْعَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ وَأَتُوبُ إِلَيْهِ",
              transliteration: "Astaghfirullāh al-‘Aẓīm alladhī lā ilāha illā huwa-l-Ḥayyul-Qayyūmu wa atūbu ilayh",
              translation: "I seek forgiveness from Allah the Magnificent, there is no deity except Him, the Ever-Living, the Sustainer, and I repent to Him.",
              benefits: const [
                "Erases sins and mistakes",
                "Opens doors of mercy",
                "Brings inner peace",
                "Can be recited anytime",
              ],
            ),
          ),
        ],
      ),
    );
  }
}