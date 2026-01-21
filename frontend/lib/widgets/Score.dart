import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class Score extends StatelessWidget {
  const Score({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Statistiques
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: _buildStatCard(Icons.menu_book, "28", "Stories Read")),
                const SizedBox(width: 4),
                Expanded(child: _buildStatCard(Icons.local_fire_department, "7", "Day Streak")),
                const SizedBox(width: 4),
                Expanded(child: _buildStatCard(Icons.favorite, "12", "Favorite")),
                const SizedBox(width: 4),
                Expanded(child: _buildStatCard(Icons.access_time, "10h 20m", "Total Time")),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Titre séparé (pas dans le fond beige)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Your Spiritual Rewards",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Section Récompenses avec fond beige arrondi
          Center(
            child: Container(
              width: 380, // largeur fixe
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5EEDC), // beige
                borderRadius: BorderRadius.circular(16), // arrondi
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: _buildRewardCard(Icons.monetization_on, "140", "Coins")),
                  const SizedBox(width: 8),
                  Expanded(child: _buildRewardCard(Icons.smart_toy, "100", "AI Coins")),
                  const SizedBox(width: 8),
                  Expanded(child: _buildRewardCard(Icons.emoji_events, "5", "Badges")),
                  const SizedBox(width: 8),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Carte Statistique (haut)
  Widget _buildStatCard(IconData icon, String value, String label) {
    return Container(
      // width: 130,
      height: 110,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.greenColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Icon(icon, color: AppColors.yellowColor, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 1,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white, 
            ),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRewardCard(IconData icon, String value, String label) {
    return Container(
      width: 130,
      height: 60,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.greenColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.yellowColor,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.yellowColor, 
            ),
          ),
        ],
      ),
    );
  }
}
