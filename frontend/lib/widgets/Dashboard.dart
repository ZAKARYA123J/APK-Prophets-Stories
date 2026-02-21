import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';

class Dashboard extends StatelessWidget {
  final void Function(String route) onItemTap;

  const Dashboard({super.key, required this.onItemTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildItem(context, Icons.quiz, l10n.quiz, () => onItemTap('/QuizIntroPage')),
          _buildDivider(),
          _buildItem(context, Icons.notifications_none, l10n.notification, () => onItemTap('/NotificationPage')),
          _buildDivider(),
          _buildItem(context, Icons.history, l10n.history, () => onItemTap('/history')),
          _buildDivider(),
          _buildItem(context, Icons.favorite_border, l10n.favorite, () => onItemTap('/FavoriteScreen')),
          _buildDivider(),
          _buildItem(context, Icons.settings, l10n.settings, () => onItemTap('/SettingsPage')),
          _buildDivider(),
          _buildItem(context, Icons.group_add, l10n.inviteYourFriends, () => onItemTap('/InviteFriendsPage')),
          _buildDivider(),
          _buildItem(context, Icons.help_outline, l10n.helpAndSupport, () => onItemTap('/ContactUsPage')),
          _buildDivider(),
          _buildLogoutItem(context, l10n.logout, () => onItemTap('/logout')),
        ],
      ),
    );
  }

  Widget _buildItem(BuildContext context, IconData icon, String label, VoidCallback onTap) {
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

  Widget _buildLogoutItem(BuildContext context, String label, VoidCallback onTap) {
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
