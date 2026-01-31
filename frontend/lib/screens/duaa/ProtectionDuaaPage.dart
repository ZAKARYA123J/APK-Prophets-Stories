import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ProtectionDuaaPage extends StatelessWidget {
  const ProtectionDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Duaa of protection",
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: " اللَّهُمَّ اخْفَظْني مِنْ بَيْنِ يَدَيْ وَمِنْ خَلْفِي وَعَنْ يُمِينِي وَعَنْ شَمَالِي",
              transliteration: "Allāhummā ihfaznī min bayni yadayya wa min khalfī wa ‘an yamīnī wa ‘an shimālī",
              translation: "O Allah, protect me from in front of me, behind me, on my right, and on my left.",
              benefits: const [
                "Protects from harm throughout the day",
                "Shields from accidents and calamities",
                "Brings peace of mind",
                "Recommended in the morning and evening",
              ],
            ),
          ),
        ],
      ),
    );
  }
}
