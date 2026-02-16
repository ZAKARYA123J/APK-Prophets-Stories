import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/home/BookMarksPage.dart';

class RecommendedStories extends StatelessWidget {
  final VoidCallback onViewAll;
  final VoidCallback onPlayMusa;
  final VoidCallback onPlayIbrahim;
  final VoidCallback onPlayIsa;

  const RecommendedStories({
    super.key,
    required this.onViewAll,
    required this.onPlayMusa,
    required this.onPlayIbrahim,
    required this.onPlayIsa,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recommended Stories',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const BookmarksPage()),
                );
              },
              child: const Text(
                'View All',
                style: TextStyle(color: AppColors.yellowColor),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        _StoryCard(
          title: 'Prophet Musa (AS)',
          subtitle: 'The Chosen Messenger',
          onTap: onPlayMusa,
        ),
        const SizedBox(height: 12),
        _StoryCard(
          title: 'Prophet Ibrahim (AS)',
          subtitle: 'The Friend of Allah',
          onTap: onPlayIbrahim,
        ),
        const SizedBox(height: 12),
        _StoryCard(
          title: 'Prophet Isa (AS)',
          subtitle: 'The Spirit of Allah',
          onTap: onPlayIsa,
        ),
      ],
    );
  }
}

class _StoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _StoryCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white, 
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey), 
        ),
        child: Row(
          children: [
            const Icon(Icons.play_circle_fill,
                color: AppColors.greenColor, size: 32),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          color: Colors.black54, fontSize: 13)),
                ],
              ),
            ),

            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
