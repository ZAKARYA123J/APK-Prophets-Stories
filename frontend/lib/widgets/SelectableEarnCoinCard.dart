import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class SelectableEarnCoinCard extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final Function(int) onSelected;
  final String amount;     // ex: "100"
  final String price;      // ex: "$2 (1.0 VC)"
  final String rc;         // ex: "1.0 RC"
  final String vc;         // ex: "1.0 VC"

  const SelectableEarnCoinCard({
    Key? key,
    required this.index,
    required this.selectedIndex,
    required this.onSelected,
    required this.amount,
    required this.price,
    required this.rc,
    required this.vc,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isSelected = index == selectedIndex;

    return GestureDetector(
      onTap: () => onSelected(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.greenColor : Colors.grey.shade300,
            width: 2,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              offset: Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          children: [
            // Icône coin
            CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.greenColor,
              child: const Icon(Icons.monetization_on, color: AppColors.yellowColor, size: 28),
            ),
            const SizedBox(width: 16),

            // Infos principales
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Montant
                  Text(
                    amount,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  // Prix en gras et plus grand
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Ligne séparatrice
                  Divider(color: Colors.grey.shade300, thickness: 1),

                  const SizedBox(height: 8),

                  // RC et VC sur la même ligne
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "RC: $rc",
                        style: const TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                      Text(
                        "VC: $vc",
                        style: const TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Cercle sélection
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.greenColor : Colors.grey,
                  width: 2,
                ),
                color: isSelected ? AppColors.greenColor : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
