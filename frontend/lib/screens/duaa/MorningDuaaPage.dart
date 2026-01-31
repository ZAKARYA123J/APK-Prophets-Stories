import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class MorningDuaaPage extends StatelessWidget {
  const MorningDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Duaa of morning",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "الخمْدُ لِلَّهِ الَّذِي أَخْتِناا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ",
              transliteration: "Alhamdu lillāh-illadhī aḥyānā baʿda mā amātanā wa ilaḥyin-nushūr",
              translation: "All praise is for Allah who gave us life after having taken it from us, and to Him is the resurrection.",
              benefits: const [
                "First words upon waking",
                "Thanks Allah for a new day",
                "Reminds us of resurrection",
                "Sets a positive tone for the day",
              ],
            ),
          ),
        ],
      ),
    );
  }
}
