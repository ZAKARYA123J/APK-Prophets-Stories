import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class PremiumServices extends StatelessWidget {
  const PremiumServices({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final services = [
      {
        'icon': Icons.child_care,
        'title': l10n.settingsKidsMode,
        'description': l10n.kidsModeFunStories,
      },
      {
        'icon': Icons.auto_awesome,
        'title': l10n.aiAssistant,
        'description': l10n.getExplanationsForAnyVerse,
      },
      {
        'icon': Icons.volume_up,
        'title': l10n.immersiveAudio,
        'description': l10n.immersiveAudioDesc,
      },
      {
        'icon': Icons.cloud,
        'title': l10n.cloudSync,
        'description': l10n.cloudSyncDesc,
      },
      {
        'icon': Icons.bolt,
        'title': l10n.dayJourney30,
        'description': l10n.guidedSpiritualPrograms,
      },
      {
        'icon': Icons.bolt,
        'title': l10n.adFree,
        'description': l10n.distractionFreeExperience,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.whatsIncluded,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: services.map((service) {
              return Container(
                width: MediaQuery.of(context).size.width / 2 - 24, 
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.yellowColor, 
                      ),
                      child: Icon(
                        (service['icon'] as IconData?) ?? Icons.star,
                        color: Colors.black,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      (service['title'] as String?) ?? '',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.greyColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      (service['description'] as String?) ?? '',
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
