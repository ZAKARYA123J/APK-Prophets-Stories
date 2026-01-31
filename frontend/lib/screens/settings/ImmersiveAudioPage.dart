import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/Header.dart';
import 'package:histoires_prophetes/widgets/SoundCard.dart';

class ImmersiveAudioPage extends StatelessWidget {
  const ImmersiveAudioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Header(
            title: "Immersive Audio",
            subtitle: "Ambient background for reading",
            onBack: () => Navigator.pop(context),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  width: 380,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    title: const Text(
                      "Enable ambient sounds during reading",
                      style: TextStyle(fontSize: 12),
                    ),
                    trailing: Switch(
                      value: false,
                      onChanged: (val) {
                        // logique d'activation
                      },
                      activeColor: AppColors.greenColor,
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  "Ambient Sounds",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                SoundCard(
                  icon: Icons.landscape,
                  title: "Desert Breeze",
                  subtitle: "Soft wind sounds inspired by the desert.",
                  onTap: () {
                  },
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.nightlight_round,
                  title: "Night Wind",
                  subtitle: "Peaceful night ambience",
                  onTap: () {
                  },
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.water_drop,
                  title: "Flowing Water",
                  subtitle: "Gentle water to help you relax and focus.",
                  onTap: () {
                  },
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.local_fire_department,
                  title: "Campfire",
                  subtitle: "Warm and peaceful crackling fire sounds.",
                  onTap: () {
                
                  },
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.park,
                  title: "Oasis",
                  subtitle: "Calm oasis ambience",
                  onTap: () {
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
