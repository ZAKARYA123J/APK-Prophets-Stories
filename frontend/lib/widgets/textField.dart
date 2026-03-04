import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class textField extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isPassword;
  final TextEditingController? controller;
  final VoidCallback? onTap;
  final bool readOnly;
  final String? errorText;
  final TextInputType? keyboardType;

  const textField({
    required this.label,
    required this.icon,
    this.isPassword = false,
    this.controller,
    this.onTap,
    this.readOnly = false,
    this.errorText,
    this.keyboardType,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: isPassword,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            suffixIcon: Icon(icon, color: AppColors.greyColor), 
            labelText: label,
            labelStyle: TextStyle(color: AppColors.greyColor),
            
            errorText: null, 
            errorBorder: OutlineInputBorder( 
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: errorText != null ? AppColors.redColor : AppColors.greyColor, 
                width: 2
              ),
            ),
            focusedErrorBorder: OutlineInputBorder( 
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: errorText != null ? AppColors.redColor : AppColors.greyColor,
                width: 2
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: errorText != null ? AppColors.redColor : AppColors.greyColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: errorText != null ? AppColors.redColor : AppColors.greyColor, 
                width: 2
              ),
            ),
          ),
        ),
        
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.error_outline, 
                  color: AppColors.redColor, 
                  size: 16,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    errorText!,
                    style: const TextStyle(
                      color: AppColors.redColor, 
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}