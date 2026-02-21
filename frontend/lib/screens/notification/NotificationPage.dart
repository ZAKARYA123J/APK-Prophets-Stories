import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final List<_NotificationItem> notifications = [
      _NotificationItem(message: l10n.notifDuaReady, time: l10n.time5MinAgo, icon: Icons.favorite),
      _NotificationItem(message: l10n.notifContinueStory, time: l10n.time30MinAgo, icon: Icons.menu_book),
      _NotificationItem(message: l10n.notifEveningDua, time: l10n.time6HoursAgo, icon: Icons.nightlight_round),
      _NotificationItem(message: l10n.notifBadgeClose, time: l10n.time9HoursAgo, icon: Icons.emoji_events),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: AppLocalizations.of(context)!.notifications,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          const SizedBox(height: 24),

          Expanded(
            child: notifications.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        '${AppLocalizations.of(context)!.yourSpaceQuiet}\n${AppLocalizations.of(context)!.whenNewDuaReminders}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: notifications.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = notifications[index];
                      return _NotificationCard(item: item);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _NotificationItem {
  final String message;
  final String time;
  final IconData icon;

  _NotificationItem({
    required this.message,
    required this.time,
    required this.icon,
  });
}

class _NotificationCard extends StatelessWidget {
  final _NotificationItem item;

  const _NotificationCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.greenColor,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              item.message,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            item.time,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
