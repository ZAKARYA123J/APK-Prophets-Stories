import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class SelectableField extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final String? errorText;

  const SelectableField({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = errorText != null
        ? AppColors.redColor
        : isSelected
            ? AppColors.yellowColor
            : Colors.grey;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onTap,
          child: AbsorbPointer(
            child: TextField(
              enabled: false,
              decoration: InputDecoration(
                labelText: label,
                labelStyle: TextStyle(
                  color: isSelected
                      ? AppColors.yellowColor
                      : Colors.grey,
                ),
                suffixIcon: Icon(
                  icon,
                  color: isSelected
                      ? AppColors.yellowColor
                      : Colors.grey,
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: borderColor,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
        ),

        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 12),
            child: Row(
              children: const [
                Icon(
                  Icons.error_outline,
                  color: AppColors.redColor,
                  size: 16,
                ),
                SizedBox(width: 6),
              ],
            ),
          ),

        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(left: 34),
            child: Text(
              errorText!,
              style: const TextStyle(
                color: AppColors.redColor,
                fontSize: 12,
              ),
            ),
          ),
      ],
    );
  }
}
