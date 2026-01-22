import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class VerseOfTheDayCard extends StatelessWidget {
  final String theme;
  final String verse;
  final String inspiration;
  final String reference;
  final IconData icon;
  final VoidCallback? onTap; 

  const VerseOfTheDayCard({
    super.key,
    required this.theme,
    required this.inspiration,
    required this.verse,
    required this.reference,
    this.icon = Icons.menu_book,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.greenColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            padding: const EdgeInsets.all(8),
            child: Icon(icon, color: AppColors.yellowColor, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(theme,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                const SizedBox(height: 8),
                Text(inspiration,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.white)),
                const SizedBox(height: 4),
                Text('"$verse"',
                    style: const TextStyle(
                        fontSize: 14, color: Colors.white)),
                const SizedBox(height: 4),
                Text(reference,
                    style: const TextStyle(
                        fontSize: 12, color: Colors.white70)),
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
