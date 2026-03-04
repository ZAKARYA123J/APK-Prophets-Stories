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
      children: [
        Expanded(child: _ActionCard(icon: Icons.bookmark_rounded, label: l10n.bookmarks, onTap: onBookmarks, color: const Color(0xFFE3F2FD), iconColor: Colors.blue)),
        const SizedBox(width: 12),
        Expanded(child: _ActionCard(icon: Icons.headphones_rounded, label: l10n.audio, onTap: onAudio, color: const Color(0xFFF3E5F5), iconColor: Colors.purple)),
        const SizedBox(width: 12),
        Expanded(child: _ActionCard(icon: Icons.download_rounded, label: l10n.download, onTap: onDownload, color: const Color(0xFFE8F5E9), iconColor: Colors.green)),
        const SizedBox(width: 12),
        Expanded(child: _ActionCard(icon: Icons.wifi_off_rounded, label: l10n.offline, onTap: onOffline, color: const Color(0xFFFFF3E0), iconColor: Colors.orange)),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color iconColor;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF2D3436),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

