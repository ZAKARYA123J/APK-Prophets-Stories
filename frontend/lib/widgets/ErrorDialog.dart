import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class ErrorDialog extends StatelessWidget {
  final String message;

  const ErrorDialog({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(30), 
        border: Border.all(color: AppColors.redColor, width: 2),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppColors.redColor),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: AppColors.redColor, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
