import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class OfflineCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int chapterCount;
  final double sizeMB;
  final IconData icon;
  final VoidCallback? onTap;

  const OfflineCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.chapterCount,
    required this.sizeMB,
    this.icon = Icons.menu_book,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.greenColor,
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
                const SizedBox(height: 6),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.black87)),
                const SizedBox(height: 4),
                Text(
                    AppLocalizations.of(context)!.chaptersCountMb(chapterCount, sizeMB.toStringAsFixed(1)),
                    style: const TextStyle(
                        fontSize: 12, color: Colors.black54)),
                const SizedBox(height: 8),
                Text(
                    AppLocalizations.of(context)!.downloaded,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.green)),
              ],
            ),
          ),
        ],
      ),
    );

    return onTap != null
        ? InkWell(onTap: onTap, borderRadius: BorderRadius.circular(12), child: content)
        : content;
  }
}
