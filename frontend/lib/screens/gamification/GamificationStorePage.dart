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
  String searchQuery = "";

  final Map<int, List<Map<String, dynamic>>> itemsByCategory = {
    0: [
      {"name": "Crescent", "desc": "Path of peace", "coins": 180, "image": "assets/images/image19.png"},
      {"name": "Lantern", "desc": "Sacred light", "coins": 100, "image": "assets/images/image18.png"},
      {"name": "Prayer beads", "desc": "Rhythm of prayer", "coins": 90, "image": "assets/images/image17.png"},
      {"name": "Prayer mat", "desc": "Space for devotion", "coins": 80, "image": "assets/images/image16.png"},
      {"name": "Quran stand", "desc": "Graceful Reading", "coins": 120, "image": "assets/images/image15.png"},
      {"name": "Calligraphy", "desc": "Art in Letters", "coins": 70, "image": "assets/images/image14.png"},
      {"name": "Masjid Halo", "desc": "Light of the Masjid", "coins": 60, "image": "assets/images/image12.png"},
      {"name": "Star of Light", "desc": "Spiritual Light", "coins": 45, "image": "assets/images/image11.png"},
      {"name": "Sacred Geometry", "desc": "Timeless Patterns", "coins": 130, "image": "assets/images/image10.png"},
    ],
    1: [
      {"name": "Hijab", "desc": "Chic & Spiritual", "coins": 70, "image": "assets/images/image19.png"},
      {"name": "Kurta", "desc": "Tradition in Style", "coins": 50, "image": "assets/images/image18.png"},
      {"name": "Abaya", "desc": "Modest fashion", "coins": 55, "image": "assets/images/image17.png"},
      {"name": "Kufi", "desc": "Classic headwear", "coins": 75, "image": "assets/images/image16.png"},
      {"name": "Niqaab", "desc": "Elegant veil", "coins": 60, "image": "assets/images/image15.png"},
      {"name": "Khimarr", "desc": "Graceful coverage", "coins": 45, "image": "assets/images/image14.png"},
      {"name": "Scarf Pins", "desc": "Secure with style", "coins": 75, "image": "assets/images/image12.png"},
      {"name": "Men's shawl", "desc": "Classic comfort", "coins": 85, "image": "assets/images/image11.png"},
      {"name": "Turban", "desc": "Elegant wrap", "coins": 35, "image": "assets/images/image10.png"},
    ],
    2: [
      {"name": "Golden stars", "desc": "Illuminate your path", "coins": 50, "image": "assets/images/image19.png"},
      {"name": "Oil lamps", "desc": "Divine radiance", "coins": 200, "image": "assets/images/image18.png"},
      {"name": "Glowing Halo", "desc": "Light from above", "coins": 160, "image": "assets/images/image17.png"},
      {"name": "Green Aura", "desc": "Divine growth", "coins": 80, "image": "assets/images/image16.png"},
      {"name": "Divine Stars", "desc": "Glow from above", "coins": 140, "image": "assets/images/image15.png"},
      {"name": "potted plants", "desc": "Nurture your soul", "coins": 120, "image": "assets/images/image14.png"},
    ],
    3: [
      {"name": "Keychain", "desc": "Carry faith with you", "coins": 60, "image": "assets/images/image19.png"},
      {"name": "Pendant", "desc": "Wear your devotion", "coins": 150, "image": "assets/images/image18.png"},
      {"name": "Compass", "desc": "Guided by faith", "coins": 135, "image": "assets/images/image17.png"},
      {"name": "Bracelet", "desc": "A token of devotion", "coins": 80, "image": "assets/images/image16.png"},
      {"name": "Incense sticks", "desc": "Aromatic prayers", "coins": 120, "image": "assets/images/image15.png"},
      {"name": "Golden Quran", "desc": "Pages of blessing", "coins": 100, "image": "assets/images/image14.png"},
    ],
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    // Filter items based on selected category and search query
    final allItemsInCategory = itemsByCategory[selectedIndex] ?? [];
    final items = allItemsInCategory.where((item) {
      final name = item["name"].toString().toLowerCase();
      final desc = item["desc"].toString().toLowerCase();
      final query = searchQuery.toLowerCase();
      return name.contains(query) || desc.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GamificationStoreHeader(
              title: l10n.spiritualShop,
              subtitle: l10n.transformEffortsIntoBlessings,
              coins: 135,
              onBack: () => Navigator.pop(context),
              onSearch: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 24),
            GamificationCategorySelector(
              selectedIndex: selectedIndex,
              onCategorySelected: (index) {
                setState(() {
                  selectedIndex = index;
                  searchQuery = ""; // Reset search when changing category
                });
              },
            ),
            const SizedBox(height: 16),
            GamificationItemGrid(items: items),
          ],
        ),
      ),
    );
  }
}
