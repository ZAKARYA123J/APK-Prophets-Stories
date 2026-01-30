import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class DuaaCategorySelector extends StatefulWidget {
  final List<String> categories;
  final Function(String) onSelected;

  const DuaaCategorySelector({
    super.key,
    required this.categories,
    required this.onSelected,
  });

  @override
  State<DuaaCategorySelector> createState() => _DuaaCategorySelectorState();
}

class _DuaaCategorySelectorState extends State<DuaaCategorySelector> {
  String selected = "All";

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: widget.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final category = widget.categories[index];
          final isSelected = category == selected;

          return GestureDetector(
            onTap: () {
              setState(() {
                selected = category;
              });
              widget.onSelected(category);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.greenColor : Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.greenColor),
              ),
              child: Center(
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : AppColors.greenColor,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
