import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class NavigationGrid extends StatelessWidget {
  final VoidCallback onBookmarks;
  final VoidCallback onAudio;
  final VoidCallback onDownload;
  final VoidCallback onOffline;

  const NavigationGrid({
    super.key,
    required this.onBookmarks,
    required this.onAudio,
    required this.onDownload,
    required this.onOffline,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ActionCard(icon: Icons.bookmark_border, label: l10n.bookmarks, onTap: onBookmarks),
        _ActionCard(icon: Icons.headphones_outlined, label: l10n.audio, onTap: onAudio),
        _ActionCard(icon: Icons.download_outlined, label: l10n.download, onTap: onDownload),
        _ActionCard(icon: Icons.wifi_off_outlined, label: l10n.offline, onTap: onOffline),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.greyColor), 
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.greyColor, size: 24),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 11, color: Colors.black),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
