import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class GamificationCategorySelector extends StatefulWidget {
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;

  const GamificationCategorySelector({
    super.key,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  State<GamificationCategorySelector> createState() =>
      _GamificationCategorySelectorState();
}

class _GamificationCategorySelectorState
    extends State<GamificationCategorySelector> {
  List<Map<String, dynamic>> _categories(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return [
      {"icon": Icons.star, "label": l10n.decorations},
      {"icon": Icons.checkroom, "label": l10n.religiousClothing},
      {"icon": Icons.auto_awesome, "label": l10n.visualEffects},
      {"icon": Icons.wb_sunny, "label": l10n.spiritualAccessories},
    ];
  }

  @override
  Widget build(BuildContext context) {
    final categories = _categories(context);
    return SizedBox(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final isSelected = widget.selectedIndex == index;
          final category = categories[index];

          return GestureDetector(
            onTap: () => widget.onCategorySelected(index),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.greenColor: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.greenColor : Colors.grey,
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(category["icon"],
                      color: isSelected ? Colors.white : Colors.black),
                  const SizedBox(width: 8),
                  Text(category["label"],
                      style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
