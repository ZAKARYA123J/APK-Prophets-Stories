import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/DuaaDetail.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class ProtectionDuaaPage extends StatelessWidget {
  const ProtectionDuaaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: l10n.duaaPageTitleProtection,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),

          Expanded(
            child: DuaaDetail(
              arabic: " اللَّهُمَّ اخْفَظْني مِنْ بَيْنِ يَدَيْ وَمِنْ خَلْفِي وَعَنْ يُمِينِي وَعَنْ شَمَالِي",
              transliteration: "Allāhummā ihfaznī min bayni yadayya wa min khalfī wa ‘an yamīnī wa ‘an shimālī",
              translation: l10n.translationProtectionDua,
              benefits: [
                l10n.benefitProtection1,
                l10n.benefitProtection2,
                l10n.benefitProtection3,
                l10n.benefitProtection4,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
