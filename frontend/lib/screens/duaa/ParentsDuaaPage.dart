import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ParentsDuaaPage extends StatelessWidget {
  const ParentsDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Duaa of parents",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: "رَبَّ ارْحَمْهُمَا كَمَا رَبِّيَانِي صَغِيرًا",
              transliteration: "Rabbi irhamhumā kamā rabbayānī ṣaghīrā",
              translation: "My Lord, have mercy upon them as they brought me up when I was small.",
              benefits: const [
                "Strengthens family bonds",
                "Fulfills the duty toward parents",
                "Increases blessings in your life",
                "Shows gratitude to parents",
              ],
            ),
          ),
        ],
      ),
    );
  }
}
