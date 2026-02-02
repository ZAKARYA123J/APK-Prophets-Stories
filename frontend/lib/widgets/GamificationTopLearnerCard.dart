import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class GamificationTopLearnerCard extends StatelessWidget {
  final String name;
  final String country;
  final int points;
  final int rank;
  final String avatarUrl;

  const GamificationTopLearnerCard({
    super.key,
    required this.name,
    required this.country,
    required this.points,
    required this.rank,
    required this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    final bool isTopThree = rank <= 3;
    final Color crownColor = rank == 1
        ? Colors.amber
        : rank == 2
            ? Colors.grey
            : Colors.brown;
    final Color bgColor = Colors.white;
    final Color medalColor = crownColor;

    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          /// Groupe 1 : Couronne
          if (isTopThree)
            Icon(Icons.emoji_events, color: crownColor, size: 24)
          else
            const SizedBox(width: 24),

          const SizedBox(width: 12),

          /// Groupe 2 : Avatar
          CircleAvatar(
            radius: 24,
            backgroundImage: avatarUrl.isNotEmpty
                ? NetworkImage(avatarUrl)
                : null,
            backgroundColor: Colors.grey.shade300,
            child: avatarUrl.isEmpty
                ? const Icon(Icons.person, color: Colors.white)
                : null,
          ),

          const SizedBox(width: 12),

          /// Groupe 3 : Infos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  country,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 4),
                Text(
                  "$points pts",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.yellowColor,
                  ),
                ),
              ],
            ),
          ),

          /// Groupe 4 : Médaille
          if (isTopThree)
            Icon(Icons.military_tech, color: medalColor, size: 24)
          else
            const SizedBox(width: 24),
        ],
      ),
    );
  }
}
