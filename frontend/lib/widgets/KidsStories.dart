import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class KidsStories extends StatelessWidget {
  const KidsStories({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final List<_StoryItem> stories = [
      _StoryItem(
        title: l10n.prophetNuhAsAndTheArk,
        iconColor: Colors.blue.shade100,
        icon: Icons.directions_boat,
        onPlay: () => debugPrint("Play Nuh"),
      ),
      _StoryItem(
        title: l10n.prophetMusaAsAndTheSea,
        iconColor: Colors.yellow.shade100,
        icon: Icons.child_friendly,
        onPlay: () => debugPrint("Play Musa"),
      ),
      _StoryItem(
        title: l10n.prophetYusufAsTheDream,
        iconColor: Colors.green.shade100,
        icon: Icons.person,
        onPlay: () => debugPrint("Play Yusuf"),
      ),
    ];

    return Column(
      children: stories
          .map((story) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: story.iconColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(story.icon,
                            color: Colors.black87, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          story.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.play_circle_fill,
                            color: AppColors.greenColor, size: 32),
                        onPressed: story.onPlay,
                      ),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }
}

class _StoryItem {
  final String title;
  final Color iconColor;
  final IconData icon;
  final VoidCallback onPlay;

  _StoryItem({
    required this.title,
    required this.iconColor,
    required this.icon,
    required this.onPlay,
  });
}
