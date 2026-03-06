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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Categories",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final isSelected = widget.selectedIndex == index;
                final category = categories[index];

                return GestureDetector(
                  onTap: () => widget.onCategorySelected(index),
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.greenColor : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected ? AppColors.greenColor : Colors.grey.shade300,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          category["icon"],
                          color: isSelected ? Colors.yellow : Colors.black87,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          category["label"],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
