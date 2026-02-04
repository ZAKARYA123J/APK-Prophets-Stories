import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class GamificationBadgeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? date;
  final bool isUnlocked;

  const GamificationBadgeCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.date,
    required this.isUnlocked,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor = Colors.white;
    final Color borderColor = isUnlocked ? AppColors.greenColor : Colors.grey;
    final Color circleColor = isUnlocked ? AppColors.greenColor : Colors.grey;
    final Color iconColor = Colors.white; 
    final Color textColor = isUnlocked ? Colors.black : Colors.grey;

    return Container(
      width: 180,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 2), 
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            offset: Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: circleColor,
            ),
            padding: const EdgeInsets.all(12),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.yellowColor, 
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: textColor,
            ),
            textAlign: TextAlign.center,
          ),
          if (isUnlocked && date != null) ...[
            const SizedBox(height: 4),
            Text(
              date!,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}
