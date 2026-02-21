import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class DownloadCard extends StatelessWidget {
  final String title;
  final int chapterCount;
  final double sizeMB;
  final bool isDownloading;
  final double? progress; 
  final VoidCallback? onPause;
  final VoidCallback? onDelete;
  final VoidCallback? onNavigate;

  const DownloadCard({
    super.key,
    required this.title,
    required this.chapterCount,
    required this.sizeMB,
    required this.isDownloading,
    this.progress,
    this.onPause,
    this.onDelete,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const Spacer(),
                if (isDownloading)
                  IconButton(
                    icon: const Icon(Icons.pause_circle,
                        color: Colors.yellow, size: 22),
                    onPressed: onPause,
                  )
                else
                  const Icon(Icons.check_circle,
                      color: Colors.green, size: 22),
              ],
            ),

            const SizedBox(height: 6),

            Text(
              AppLocalizations.of(context)!.chaptersCountMb(chapterCount, sizeMB.toStringAsFixed(1)),
              style: const TextStyle(color: Colors.black54),
            ),

            if (isDownloading)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  AppLocalizations.of(context)!.downloadingPercent(((progress ?? 0) * 100).toStringAsFixed(0)),
                  style: const TextStyle(color: Colors.black),
                ),
              ),

            if (isDownloading && progress != null) ...[
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  color: AppColors.yellowColor,
                  backgroundColor: Colors.grey.shade300,
                ),
              ),
            ],

            if (!isDownloading)
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: const Icon(Icons.delete_outline,
                        color: Colors.black, size: 22),
                    onPressed: onDelete,
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward_ios,
                        color: Colors.black, size: 18),
                    onPressed: onNavigate,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
