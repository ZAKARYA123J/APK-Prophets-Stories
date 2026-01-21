import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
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
          child: Column(
            children: [
              // 👤 Header profil
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Row(
                  children: [
                    // Avatar
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: AppColors.greenColor,
                      child: const Icon(Icons.person, color: Colors.white, size: 30),
                    ),
                    const SizedBox(width: 12),
                    // Nom + niveau
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Amir Hassan",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.beigeColor,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                "Level 2 – Apprentice Reader",
                                style: TextStyle(fontSize: 12, color: Colors.black),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text("45%", style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.edit, color: AppColors.yellowColor),
                      onPressed: () {
                        // Action modifier profil
                      },
                    ),
                  ],
                ),
              ),

              // 🌟 Go Premium
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.yellowColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Go Premium – Unlock all features & remove ads",
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 📊 Score (Statistiques + Récompenses)
              const Score(),

              const SizedBox(height: 24),

              // 📋 Dashboard (menu)
              Dashboard(
                onItemTap: (route) {
                  // Navigation vers les écrans
                  Navigator.pushNamed(context, route);
                },
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
