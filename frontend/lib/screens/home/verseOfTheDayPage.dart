import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/audio/AudioPage.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/VerseOfTheDayCard.dart';

class VerseOfTheDayPage extends StatelessWidget {
  final String theme;
  final String verse;
  final String inspiration;
  final String reference;
  final IconData icon;

  const VerseOfTheDayPage({
    super.key,
    required this.theme,
    required this.inspiration,
    required this.verse,
    required this.reference,
    this.icon = Icons.menu_book,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: "Verse of the Day",
              subtitle: "Inspiration of the day",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            VerseOfTheDayCard(
              theme: theme,
              inspiration: inspiration,
              verse: verse,
              reference: reference,
              icon: icon,
            ),

            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  onPressed: () { Navigator.push( context, MaterialPageRoute( builder: (context) => const AudioPage(), ), ); },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text("Play Audio"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.yellowColor,
                    foregroundColor: AppColors.greenColor,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),

                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: IconButton(
                    onPressed: () {
                      debugPrint("Share tapped");
                    },
                    icon: const Icon(Icons.share, color: AppColors.greenColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
