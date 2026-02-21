import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/OfflineCard.dart'; 

class OfflinePage extends StatelessWidget {
  const OfflinePage({super.key});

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
              title: AppLocalizations.of(context)!.offlineMode,
              subtitle: AppLocalizations.of(context)!.yourDownloadedStories,
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 24),

            OfflineCard(
              title: AppLocalizations.of(context)!.prophetYusufAs,
              subtitle: AppLocalizations.of(context)!.theStoryOfPatienceDreams,
              chapterCount: 12,
              sizeMB: 12.5,
              icon: Icons.menu_book,
              onTap: () => debugPrint("Open Yusuf"),
            ),

            const SizedBox(height: 12),

            OfflineCard(
              title: AppLocalizations.of(context)!.prophetIbrahimAs,
              subtitle: AppLocalizations.of(context)!.fatherOfProphets,
              chapterCount: 8,
              sizeMB: 12.5,
              icon: Icons.menu_book,
              onTap: () => debugPrint("Open Ibrahim"),
            ),
          ],
        ),
      ),
    );
  }
}
