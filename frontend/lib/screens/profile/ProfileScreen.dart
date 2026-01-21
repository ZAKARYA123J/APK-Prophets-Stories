import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/profile/PremiumPage.dart';
import 'package:histoires_prophetes/widgets/BottomNav.dart';
import 'package:histoires_prophetes/widgets/LearningLevel.dart';
import 'package:histoires_prophetes/widgets/PremiumNav.dart';
import 'package:histoires_prophetes/widgets/ProfileHeader.dart';
import 'package:histoires_prophetes/widgets/score.dart';
import 'package:histoires_prophetes/widgets/dashboard.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ProfileHeader(userName: 'Amir Hassan'),
               const SizedBox(height: 30),
              LearningLevel( title: 'Level 2 – Apprentice Reader', progress: 0.45, ),
              const SizedBox(height: 20),
              PremiumNav(onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PremiumPage()),
                );
              }),
              const SizedBox(height: 16),
              const Score(),
              const SizedBox(height: 16),
              Dashboard(
                onItemTap: (route) {
                  Navigator.pushNamed(context, route);
                },
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
