import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/GamificationCategories.dart';
import 'package:histoires_prophetes/widgets/GamificationStoreHeader.dart';
import 'package:histoires_prophetes/widgets/GamificationStoreItemCard.dart';

class GamificationStorePage extends StatefulWidget {
  const GamificationStorePage({super.key});

  @override
  State<GamificationStorePage> createState() => _GamificationStorePageState();
}

class _GamificationStorePageState extends State<GamificationStorePage> {
  int selectedIndex = 0;

  // 👉 Définition des catégories
  final categories = [
    GaamificationCategories(label: "Decorations", icon: Icons.star, iconColor: Colors.yellow),
    GaamificationCategories(label: "Religious Clothing", icon: Icons.checkroom, iconColor: Colors.green),
    GaamificationCategories(label: "Visual Effects", icon: Icons.auto_awesome, iconColor: Colors.blue),
    GaamificationCategories(label: "Spiritual Accessories", icon: Icons.wb_sunny, iconColor: Colors.orange),
  ];

  // 👉 Données par catégorie
  final decorations = [
    GamificationStoreItemCard(icon: Icons.star, title: "Crescent", description: "Path of peace", coins: 180),
    GamificationStoreItemCard(icon: Icons.light, title: "Lantern", description: "Sacred light", coins: 100),
    GamificationStoreItemCard(icon: Icons.circle, title: "Prayer beads", description: "Rhythm of prayer", coins: 90),
  ];

  final clothing = [
    GamificationStoreItemCard(icon: Icons.checkroom, title: "Hijab", description: "Chic & Spiritual", coins: 70),
    GamificationStoreItemCard(icon: Icons.checkroom, title: "Kurta", description: "Tradition in Style", coins: 50),
    GamificationStoreItemCard(icon: Icons.checkroom, title: "Abaya", description: "Modest fashion", coins: 55),
  ];

  final visualEffects = [
    GamificationStoreItemCard(icon: Icons.auto_awesome, title: "Golden stars", description: "Illuminate your path", coins: 50),
    GamificationStoreItemCard(icon: Icons.wb_incandescent, title: "Oil lamps", description: "Divine radiance", coins: 200),
  ];

  final accessories = [
    GamificationStoreItemCard(icon: Icons.key, title: "Keychain", description: "Carry faith with you", coins: 60),
    GamificationStoreItemCard(icon: Icons.diamond, title: "Pendant", description: "Wear your devotion", coins: 150),
  ];

  @override
  Widget build(BuildContext context) {
    // 👉 Choisir les items selon la section sélectionnée
    List<Widget> currentItems;
    switch (selectedIndex) {
      case 0:
        currentItems = decorations;
        break;
      case 1:
        currentItems = clothing;
        break;
      case 2:
        currentItems = visualEffects;
        break;
      case 3:
        currentItems = accessories;
        break;
      default:
        currentItems = [];
    }

    return Scaffold(
      appBar: GamificationStoreHeader(
        title: "Spiritual shop",
        subtitle: "Transform your efforts into blessings.",
        coins: 135,
        onBack: () => Navigator.pop(context),
      ),
      body: Column(
        children: [
          CategoryScroller(
            categories: categories,
            onSelected: (category) {
              setState(() {
                selectedIndex = categories.indexOf(category);
              });
            },
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: currentItems,
            ),
          ),
        ],
      ),
    );
  }
}
