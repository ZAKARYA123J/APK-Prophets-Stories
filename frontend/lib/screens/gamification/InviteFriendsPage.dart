import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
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
              title: AppLocalizations.of(context)!.inviteYourFriends,
              subtitle: AppLocalizations.of(context)!.shareAndEarnRewards,
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                GamificationStatCard(
                  color: AppColors.yellowColor,
                  icon: Icons.group,
                  value: "7",
                  label: AppLocalizations.of(context)!.friendsInvited,
                ),
                GamificationStatCard(
                  color: AppColors.greenColor,
                  icon: Icons.card_giftcard,
                  value: "250",
                  label: AppLocalizations.of(context)!.earnedGoodDeeds,
                ),
              ],
            ),
            const SizedBox(height: 20),

            GamificationReferralCard(),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomButton(
                text: AppLocalizations.of(context)!.shareInviteLink,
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
