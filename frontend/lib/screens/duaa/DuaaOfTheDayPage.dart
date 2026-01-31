import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class DuaaOfTheDayPage extends StatelessWidget {
  const DuaaOfTheDayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Duaa of the day",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          
          Expanded(
            child: DuaaDetail(
              arabic: "اللَّهُمَّ إِنِّي أَسْأَلُكَ الْعُقُو وَالْعَافِيَةَ",
              transliteration: "Allāhummā innī as'aluka al-'afwa wal-'āfiyah",
              translation: "O Allah, I ask You for forgiveness and well-being.",
              benefits: const [
                "Comprehensive dua for forgiveness and health",
                "Combines spiritual and physical well-being",
                "Can be recited anytime",
              ],
            ),
          ),
        ],
      ),
    );
  }
}