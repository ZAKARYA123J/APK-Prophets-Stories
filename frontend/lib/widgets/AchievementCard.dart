import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class AchievementCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String rewardText;
  final VoidCallback? onTap;

  const AchievementCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.rewardText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 381,
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: const [
            BoxShadow(
              color: Color(0x33000000),
              offset: Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          children: [
            /// Icône dans cercle vert
            Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.greenColor,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24,
              ),
            ),

            const SizedBox(width: 12),

            /// Texte principal
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            Text(
              rewardText,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppColors.yellowColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
