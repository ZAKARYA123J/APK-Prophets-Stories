import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/GamificationCategorySelector.dart';
import 'package:histoires_prophetes/widgets/GamificationStoreHeader.dart';
import 'package:histoires_prophetes/widgets/GamificationItemGrid.dart';

class GamificationStorePage extends StatefulWidget {
  const GamificationStorePage({super.key});

  @override
  State<GamificationStorePage> createState() => _GamificationStorePageState();
}

class _GamificationStorePageState extends State<GamificationStorePage> {
  int selectedIndex = 0;

  final Map<int, List<Map<String, dynamic>>> itemsByCategory = {
    0: [
      {"name": "Crescent", "desc": "Path of peace", "coins": 180},
      {"name": "Lantern", "desc": "Sacred light", "coins": 100},
      {"name": "Prayer beads", "desc": "Rhythm of prayer", "coins": 90},
      {"name": "Prayer mat", "desc": "Space for devotion", "coins": 80},
      {"name": "Quran stand", "desc": "Graceful Reading", "coins": 120},
      {"name": "Calligraphy", "desc": "Art in Letters", "coins": 70},
      {"name": "Masjid Halo", "desc": "Light of the Masjid", "coins": 60},
      {"name": "Star of Light", "desc": "Spiritual Light", "coins": 45},
      {"name": "Sacred Geometry", "desc": "Timeless Patterns", "coins": 130},
    ],
    1: [
    {"name": "Hijab", "desc": "Chic & Spiritual", "coins": 70},
    {"name": "Kurta", "desc": "Tradition in Style", "coins": 50},
    {"name": "Abaya", "desc": "Modest fashion", "coins": 55},
    {"name": "Kufi", "desc": "Classic headwear", "coins": 75},
    {"name": "Niqaab", "desc": "Elegant veil", "coins": 60},
    {"name": "Khimarr", "desc": "Graceful coverage", "coins": 45},
    {"name": "Scarf Pins", "desc": "Secure with style", "coins": 75},
    {"name": "Men's shawl", "desc": "Classic comfort", "coins": 85},
    {"name": "Turban", "desc": "Elegant wrap", "coins": 35},
  ],
  2: [
    {"name": "Golden stars", "desc": "Illuminate your path", "coins": 50},
    {"name": "Oil lamps", "desc": "Divine radiance", "coins": 200},
    {"name": "Glowing Halo", "desc": "Light from above", "coins": 160},
    {"name": "Green Aura", "desc": "Divine growth", "coins": 80},
    {"name": "Divine Stars", "desc": "Glow from above", "coins": 140},
    {"name": "potted plants", "desc": "Nurture your soul", "coins": 120},
  ],
  3: [
    {"name": "Keychain", "desc": "Carry faith with you", "coins": 60},
    {"name": "Pendant", "desc": "Wear your devotion", "coins": 150},
    {"name": "Compass", "desc": "Guided by faith", "coins": 135},
    {"name": "Bracelet", "desc": "A token of devotion", "coins": 80},
    {"name": "Incense sticks", "desc": "Aromatic prayers", "coins": 120},
    {"name": "Golden Quran", "desc": "Pages of blessing", "coins": 100},
  ],
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final items = itemsByCategory[selectedIndex] ?? [];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GamificationStoreHeader(
              title: l10n.spiritualShop,
              subtitle: l10n.transformEffortsIntoBlessings,
              coins: 135,
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 20),
            GamificationCategorySelector(
              selectedIndex: selectedIndex,
              onCategorySelected: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),
            const SizedBox(height: 8),
            GamificationItemGrid(items: items),
          ],
        ),
      ),
    );
  }
}
