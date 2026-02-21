import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class DuaaCategorySelector extends StatefulWidget {
  final List<String> categoryKeys;
  final Function(String) onSelected;

  const DuaaCategorySelector({
    super.key,
    required this.categoryKeys,
    required this.onSelected,
  });

  @override
  State<DuaaCategorySelector> createState() => _DuaaCategorySelectorState();
}

class _DuaaCategorySelectorState extends State<DuaaCategorySelector> {
  String selected = "All";

  String _categoryLabel(BuildContext context, String key) {
    final l10n = AppLocalizations.of(context)!;
    switch (key) {
      case 'All':
        return l10n.categoryAll;
      case 'Morning':
        return l10n.categoryMorning;
      case 'Evening':
        return l10n.categoryEvening;
      case 'Protection':
        return l10n.categoryProtection;
      case 'Gratitude':
        return l10n.categoryGratitude;
      case 'Forgiveness':
        return l10n.categoryForgiveness;
      case 'Parents':
        return l10n.categoryParents;
      case 'Anxiety':
        return l10n.categoryAnxiety;
      case 'Travel':
        return l10n.categoryTravel;
      default:
        return key;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: widget.categoryKeys.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final key = widget.categoryKeys[index];
          final isSelected = key == selected;

          return GestureDetector(
            onTap: () {
              setState(() {
                selected = key;
              });
              widget.onSelected(key);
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
                  _categoryLabel(context, key),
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
