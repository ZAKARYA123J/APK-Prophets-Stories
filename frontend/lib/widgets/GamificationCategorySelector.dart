import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';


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
  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.star, "label": "Decorations"},
    {"icon": Icons.checkroom, "label": "Religious Clothing"},
    {"icon": Icons.auto_awesome, "label": "Visual Effects"},
    {"icon": Icons.wb_sunny, "label": "Spiritual Accessories"},
  ];

  @override
  Widget build(BuildContext context) {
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
