import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class GamificationSpecialRewards extends StatelessWidget {
  const GamificationSpecialRewards({super.key});

  @override
  Widget build(BuildContext context) {
    Widget rewardCard({
      required String title,
      required String description,
      required Color color,
      required IconData icon,
    }) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const Icon(Icons.star, color: AppColors.greenColor, size: 28),
              const SizedBox(width: 8),
              Text(
                AppLocalizations.of(context)!.specialRewards,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.greenColor,
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.lightYellowColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              rewardCard(
                title: AppLocalizations.of(context)!.bronzeBadge,
                description: AppLocalizations.of(context)!.refer5Friends,
                color: Colors.brown,
                icon: Icons.emoji_events,
              ),
              rewardCard(
                title: AppLocalizations.of(context)!.silverBadge,
                description: AppLocalizations.of(context)!.refer10Friends,
                color: Colors.grey,
                icon: Icons.emoji_events,
              ),
              rewardCard(
                title: AppLocalizations.of(context)!.goldBadge,
                description: AppLocalizations.of(context)!.refer20Friends,
                color: AppColors.yellowColor,
                icon: Icons.emoji_events,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
