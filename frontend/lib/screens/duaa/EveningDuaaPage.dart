import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class EveningDuaaPage extends StatelessWidget {
  const EveningDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Duaa of evening",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا",
              transliteration: "Bismika Allāhumma amūtu wa ahyā",
              translation: "In Your name, O Allah, I die and I live.",
              benefits: const [
                "Perfect dua before sleep",
                "Prepares the soul for rest",
                "Seeks Allah's protection during the night",
              ],
            ),
          ),
        ],
      ),
    );
  }
}
