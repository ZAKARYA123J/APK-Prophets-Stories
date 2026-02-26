import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

/// Inline banner in the same style as [ErrorDialog]: rounded border, icon + message.
/// Use [isSuccess] true for green (e.g. "Code sent"), false for red (e.g. "Failed to send").
class StatusBanner extends StatelessWidget {
  final bool isSuccess;
  final String message;

  const StatusBanner({
    super.key,
    required this.isSuccess,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSuccess ? AppColors.greenColor : AppColors.redColor;
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 2),
      ),
      child: Row(
        children: [
          Icon(
            isSuccess ? Icons.check_circle_outline : Icons.error_outline,
            color: color,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: color, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
