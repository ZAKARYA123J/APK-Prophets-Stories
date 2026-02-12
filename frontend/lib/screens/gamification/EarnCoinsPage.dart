import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/GamificationChallengeHeader.dart';
import 'package:histoires_prophetes/widgets/SelectableEarnCoinCard.dart';

class EarnCoinsPage extends StatefulWidget {
  const EarnCoinsPage({Key? key}) : super(key: key);

  @override
  State<EarnCoinsPage> createState() => _EarnCoinsPageState();
}

class _EarnCoinsPageState extends State<EarnCoinsPage> {
  int selectedCardIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GamificationChallengeHeader(
        title: "Earn Coins",
        subtitle: "Complete tasks to collect more coins",
        coins: 100,
        onBack: () => Navigator.pop(context),
      ),
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x22000000),
                    offset: Offset(0, 2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "My Balance",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      Icon(Icons.monetization_on,
                          color: AppColors.yellowColor),
                      SizedBox(width: 6),
                      Text(
                        "100",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _StatChip(title: "Today", value: "+25"),
                      _StatChip(title: "This week", value: "+100"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            SelectableEarnCoinCard(
              index: 0,
              selectedIndex: selectedCardIndex,
              onSelected: _onSelect,
              amount: "100",
              price: "\$2 (1.0 VC)",
              rc: "1.0 RC",
              vc: "1.0 VC",
            ),
            SelectableEarnCoinCard(
              index: 1,
              selectedIndex: selectedCardIndex,
              onSelected: _onSelect,
              amount: "300",
              price: "\$5 (3.0 VC)",
              rc: "5.0 RC",
              vc: "1.0 VC",
            ),
            SelectableEarnCoinCard(
              index: 2,
              selectedIndex: selectedCardIndex,
              onSelected: _onSelect,
              amount: "700",
              price: "\$10 (7.0 VC)",
              rc: "1.0 RC",
              vc: "1.0 VC",
            ),
            SelectableEarnCoinCard(
              index: 3,
              selectedIndex: selectedCardIndex,
              onSelected: _onSelect,
              amount: "1500",
              price: "\$20 (1.0 VC)",
              rc: "1.0 RC",
              vc: "1.0 VC",
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _onSelect(int index) {
    setState(() {
      selectedCardIndex = index;
    });
  }
}

class _StatChip extends StatelessWidget {
  final String title;
  final String value;

  const _StatChip({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.beigeColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.greenColor,
            ),
          ),
        ],
      ),
    );
  }
}
