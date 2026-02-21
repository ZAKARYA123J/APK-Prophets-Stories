import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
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
            title: AppLocalizations.of(context)!.immersiveAudio,
            subtitle: AppLocalizations.of(context)!.ambientBackgroundForReading,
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
                    title: Text(
                      AppLocalizations.of(context)!.enableAmbientSounds,
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: Switch(
                      value: false,
                      onChanged: (val) {},
                      activeColor: AppColors.greenColor,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  AppLocalizations.of(context)!.ambientSounds,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                SoundCard(
                  icon: Icons.landscape,
                  title: AppLocalizations.of(context)!.desertBreeze,
                  subtitle: AppLocalizations.of(context)!.softWindSounds,
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.nightlight_round,
                  title: AppLocalizations.of(context)!.nightWind,
                  subtitle: AppLocalizations.of(context)!.peacefulNightAmbience,
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.water_drop,
                  title: AppLocalizations.of(context)!.flowingWater,
                  subtitle: AppLocalizations.of(context)!.gentleWaterRelax,
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.local_fire_department,
                  title: AppLocalizations.of(context)!.campfire,
                  subtitle: AppLocalizations.of(context)!.warmCracklingFire,
                  onTap: () {},
                ),
                const SizedBox(height: 12),
                SoundCard(
                  icon: Icons.park,
                  title: AppLocalizations.of(context)!.oasis,
                  subtitle: AppLocalizations.of(context)!.calmOasisAmbience,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
