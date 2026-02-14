import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class Dashboard extends StatelessWidget {
  final void Function(String route) onItemTap;

  const Dashboard({super.key, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildItem(Icons.quiz, 'Quiz', () => onItemTap('/QuizIntroPage')),
          _buildDivider(),
          _buildItem(Icons.notifications_none, 'Notification', () => onItemTap('/NotificationPage')),
          _buildDivider(),
          _buildItem(Icons.history, 'History', () => onItemTap('/history')),
          _buildDivider(),
          _buildItem(Icons.favorite_border, 'Favorite', () => onItemTap('/FavoriteScreen')),
          _buildDivider(),
          _buildItem(Icons.settings, 'Settings', () => onItemTap('/SettingsPage')),
          _buildDivider(),
          _buildItem(Icons.group_add, 'Invite Your Friends', () => onItemTap('/InviteFriendsPage')),
          _buildDivider(),
          _buildItem(Icons.help_outline, 'Help & Support', () => onItemTap('/ContactUsPage')),
          _buildDivider(),
          _buildLogoutItem('Logout', () => onItemTap('/logout')),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Icon(icon, color: AppColors.greyColor),
      title: Text(
        label,
        style: const TextStyle(fontSize: 16, color: AppColors.greyColor),
      ),
      trailing: const Icon(Icons.chevron_right, color: AppColors.greyColor),
      onTap: onTap,
    );
  }

  Widget _buildLogoutItem(String label, VoidCallback onTap) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: const Icon(Icons.chevron_left, color: Colors.red), // icône inversée
      title: Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: Colors.grey.shade300);
  }
}
