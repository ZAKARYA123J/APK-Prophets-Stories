import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/audio/JournalPage.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';

class AudioPage extends StatelessWidget {
  const AudioPage({super.key});

  void _showLanguageDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String selectedLanguage = "English";
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(l10n.chooseLanguage),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  RadioListTile(
                    title: Text(l10n.arabic),
                    value: "Arabic",
                    groupValue: selectedLanguage,
                    onChanged: (value) {
                      setState(() => selectedLanguage = value!);
                    },
                  ),
                  RadioListTile(
                    title: Text(l10n.english),
                    value: "English",
                    groupValue: selectedLanguage,
                    onChanged: (value) {
                      setState(() => selectedLanguage = value!);
                    },
                  ),
                  RadioListTile(
                    title: Text(l10n.french),
                    value: "French",
                    groupValue: selectedLanguage,
                    onChanged: (value) {
                      setState(() => selectedLanguage = value!);
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  child: Text(l10n.cancel),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.yellowColor,
                  ),
                  child: Text(l10n.ok),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: AppLocalizations.of(context)!.audioStory,
              subtitle: "",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.nowPlaying,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.yellowColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.storyOfProphetYusuf,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.chapterDreamInterpretation,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Image(
                    image: AssetImage('assets/images/image12.png'),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 24),
                  Slider(
                    value: 3.75,
                    min: 0,
                    max: 8.75,
                    activeColor: AppColors.greyColor,
                    inactiveColor: Colors.grey.shade300,
                    onChanged: (value) {},
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("3:45", style: TextStyle(color: Colors.black)),
                      Text("8:45", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.yellowColor,
                        child: const Icon(Icons.replay_10, color: Colors.white),
                      ),
                      const SizedBox(width: 32),
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.yellowColor,
                        child: const Icon(Icons.play_arrow,
                            color: Colors.white, size: 30),
                      ),
                      const SizedBox(width: 32),
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.yellowColor,
                        child: const Icon(Icons.forward_10, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  GestureDetector(
                    onTap: () => _showLanguageDialog(context),
                    child: Text(
                      AppLocalizations.of(context)!.chooseLanguage,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  CustomButton(
                    text: AppLocalizations.of(context)!.downloadAudio,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const JournalPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.book_outlined,
                          color: AppColors.greenColor),
                      label: Text(
                        AppLocalizations.of(context)!.openJournal,
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.greenColor,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(
                            color: AppColors.yellowColor, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
