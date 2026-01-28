import 'package:flutter/material.dart';
import 'package:histoires_prophetes/widgets/header.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_NotificationItem> notifications = [
      _NotificationItem(
        message: "Your Dua of the Day is ready. Take a moment to reflect.",
        time: "5 min ago",
        icon: Icons.favorite,
      ),
      _NotificationItem(
        message: "Ready to learn something inspiring today? Continue your story.",
        time: "30 min ago",
        icon: Icons.menu_book,
      ),
      _NotificationItem(
        message: "As the day ends, recite your evening dua for peace.",
        time: "6 hours ago",
        icon: Icons.nightlight_round,
      ),
      _NotificationItem(
        message: "You're close to your next badge, keep going.",
        time: "9 hours ago",
        icon: Icons.emoji_events,
      ),
      
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: "Notifications",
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
                        "Your space is quiet for now.\nWhen new dua reminders or updates come in, you'll see them here.",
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
