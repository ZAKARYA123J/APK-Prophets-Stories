import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class GamificationWeeklyProgressChart extends StatelessWidget {
  const GamificationWeeklyProgressChart({super.key});

  final List<_BarData> bars = const [
    _BarData(day: "Mon", value: 10, color: Colors.blue),
    _BarData(day: "Tue", value: 9, color: Colors.green),
    _BarData(day: "Wed", value: 15, color: Colors.yellow),
    _BarData(day: "Thu", value: 22, color: Colors.red),
    _BarData(day: "Fri", value: 27, color: Colors.purple),
    _BarData(day: "Sat", value: 22, color: Colors.pink),
    _BarData(day: "Sun", value: 25, color: Colors.orange),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                "Your Weekly Spiritual Progress",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 24),

            /// Courbe verticale
            SizedBox(
              height: 160,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: bars.map((bar) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        width: 16,
                        height: bar.value * 5.0, // échelle pour 30 max
                        decoration: BoxDecoration(
                          color: bar.color,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        bar.day,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),

            /// Total hebdomadaire
            const Center(
              child: Column(
                children: [
                  Text(
                    "Your Weekly Total Coins",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "135",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.greenColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarData {
  final String day;
  final int value;
  final Color color;

  const _BarData({
    required this.day,
    required this.value,
    required this.color,
  });
}
