import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class Pricing extends StatelessWidget {
  const Pricing({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, 
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Text(
            "Choose Your Plan",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 5),

        _buildPlanCard(
          priceMain: "4.99",
          priceSuffix: "/month",
          title: "Monthly",
        ),

        _buildPlanCard(
          priceMain: "20.99",
          title: "Quarterly",
        ),

        _buildPlanCard(
          priceMain: "34.99",
          priceSuffix: "/year",
          title: "Yearly",
          badgeText: "Best Value",
          discountText: "Save 33%",
          fixedHeight: 140,
        ),
      ],
    );
  }

  Widget _buildPlanCard({
    required String priceMain,
    String? priceSuffix,
    required String title,
    String? badgeText,
    String? discountText,
    double? fixedHeight,
  }) {
    return Container(
      width: 380, 
      height: fixedHeight, 
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "\$$priceMain",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (priceSuffix != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Text(
                        priceSuffix,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (discountText != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    discountText,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.yellowColor, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),

          if (badgeText != null)
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.yellowColor,
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Text(
                  badgeText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
