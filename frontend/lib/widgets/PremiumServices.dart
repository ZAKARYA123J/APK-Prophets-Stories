import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class PremiumServices extends StatelessWidget {
  const PremiumServices({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {
        'icon': Icons.child_care,
        'title': 'Kids Mode',
        'description': 'Fun, interactive learning for children',
      },
      {
        'icon': Icons.auto_awesome, 
        'title': 'AI Assistant',
        'description': 'Get explanations for any verse',
      },
      {
        'icon': Icons.volume_up, 
        'title': 'Immersive Audio',
        'description': 'Ambient sounds & narration',
      },
      {
        'icon': Icons.cloud, 
        'title': 'Cloud Sync',
        'description': 'Sync across all your devices',
      },
      {
        'icon': Icons.bolt, 
        'title': '30-Day Journey',
        'description': 'Guided spiritual programs',
      },
      {
        'icon': Icons.bolt, 
        'title': 'Ad-Free',
        'description': 'Distraction-free experience',
      },
    ];

    return Container(
      // color: Colors.white, 
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "What's included",
            style: TextStyle(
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
                        service['icon'] as IconData,
                        color: Colors.black, 
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      service['title'] as String,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.greyColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      service['description'] as String,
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
