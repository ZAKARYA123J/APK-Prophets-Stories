import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/GamificationReferralCard.dart';
import 'package:histoires_prophetes/widgets/GamificationSpecialRewards.dart';
import 'package:histoires_prophetes/widgets/GamificationStatCard.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class InviteFriendsPage extends StatelessWidget {
  const InviteFriendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Header(
              title: "Invite your Friends",
              subtitle: "Share and earn rewards",
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 20),

            Row(
              children: const [
                GamificationStatCard(
                  color: AppColors.yellowColor,
                  icon: Icons.group,
                  value: "7",
                  label: "Friends Invited",
                ),
                GamificationStatCard(
                  color: AppColors.greenColor,
                  icon: Icons.card_giftcard,
                  value: "250",
                  label: "Earned Good Deeds",
                ),
              ],
            ),
            const SizedBox(height: 20),

            const GamificationReferralCard(),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                text: "Share Invite Link",
                onPressed: () {
                },
              ),
            ),
            const SizedBox(height: 16),
            const SizedBox(height: 24),
            GamificationSpecialRewards(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
