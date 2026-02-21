import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/DownloadCard.dart';

class DownloadsPage extends StatelessWidget {
  const DownloadsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double usedGB = 2.8;
    final double totalGB = 512;
    final double percent = (usedGB / totalGB).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: AppLocalizations.of(context)!.downloads,
              subtitle: AppLocalizations.of(context)!.yourDownloadedStories,
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            Column(
              children: [
                DownloadCard(
                  title: AppLocalizations.of(context)!.prophetMusaAs,
                  chapterCount: 12,
                  sizeMB: 12.5,
                  isDownloading: true,
                  progress: 0.1,
                  onPause: () => debugPrint("Pause Musa"),
                ),
                DownloadCard(
                  title: AppLocalizations.of(context)!.prophetYusufAs,
                  chapterCount: 12,
                  sizeMB: 12.5,
                  isDownloading: false,
                  onDelete: () => debugPrint("Delete Yusuf"),
                  onNavigate: () => debugPrint("Navigate to Yusuf"),
                ),
              ],
            ),

            const SizedBox(height: 32),

            Text(
              AppLocalizations.of(context)!.storage,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: percent,
                minHeight: 10,
                backgroundColor: Colors.grey.shade300,
                color: Colors.yellow,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppLocalizations.of(context)!.gbUsed(usedGB.toStringAsFixed(1)),
                  style: const TextStyle(color: Colors.black54),
                ),
                Text(
                  AppLocalizations.of(context)!.gbTotal(totalGB.toStringAsFixed(0)),
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
