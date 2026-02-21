import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/home/verseOfTheDayPage.dart';
import 'package:histoires_prophetes/widgets/VerseOfTheDayCard.dart';

class VerseOfTheDay extends StatelessWidget {
  final String theme;
  final String verse;
  final String inspiration;
  final String reference;
  final IconData icon;

  const VerseOfTheDay({
    super.key,
    required this.theme,
    required this.inspiration,
    required this.verse,
    required this.reference,
    this.icon = Icons.menu_book,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.verseOfTheDay,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),

        VerseOfTheDayCard(
          theme: theme,
          inspiration: inspiration,
          verse: verse,
          reference: reference,
          icon: icon,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => VerseOfTheDayPage(
                  theme: theme,
                  inspiration: inspiration,
                  verse: verse,
                  reference: reference,
                  icon: icon,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
