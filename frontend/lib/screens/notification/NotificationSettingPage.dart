import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class NotificationSettingsPage extends StatefulWidget {
  const NotificationSettingsPage({super.key});

  @override
  State<NotificationSettingsPage> createState() => _NotificationSettingsPageState();
}

class _NotificationSettingsPageState extends State<NotificationSettingsPage> {
  bool enableAll = true;
  bool duaOfDay = true;
  bool morningReminder = true;
  bool eveningReminder = true;
  bool eventsReminder = true;

  void _toggleEnableAll(bool value) {
    setState(() {
      enableAll = value;
      if (value) {
        duaOfDay = true;
        morningReminder = true;
        eveningReminder = true;
        eventsReminder = true;
      } else {
        duaOfDay = false;
        morningReminder = false;
        eveningReminder = false;
        eventsReminder = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Header(
            title: AppLocalizations.of(context)!.notificationSettings,
            subtitle: "",
            onBack: () => Navigator.pop(context),
          ),
          const SizedBox(height: 24),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildToggle(
                  title: AppLocalizations.of(context)!.enableAllNotifications,
                  subtitle: AppLocalizations.of(context)!.turnOnAllNotificationTypes,
                  value: enableAll,
                  onChanged: _toggleEnableAll,
                ),
                _buildDivider(),

                _buildToggle(
                  title: AppLocalizations.of(context)!.duaOfTheDay,
                  subtitle: AppLocalizations.of(context)!.dailyInspirationalReminder,
                  value: duaOfDay,
                  onChanged: (val) => setState(() => duaOfDay = val),
                ),
                _buildDivider(),

                _buildToggle(
                  title: AppLocalizations.of(context)!.morningReminder,
                  subtitle: AppLocalizations.of(context)!.reminderAt7,
                  value: morningReminder,
                  onChanged: (val) => setState(() => morningReminder = val),
                ),
                _buildDivider(),

                _buildToggle(
                  title: AppLocalizations.of(context)!.eveningReminder,
                  subtitle: AppLocalizations.of(context)!.reminderAt8,
                  value: eveningReminder,
                  onChanged: (val) => setState(() => eveningReminder = val),
                ),
                _buildDivider(),

                _buildToggle(
                  title: AppLocalizations.of(context)!.eventsReminder,
                  subtitle: AppLocalizations.of(context)!.specialEventsNotifications,
                  value: eventsReminder,
                  onChanged: (val) => setState(() => eventsReminder = val),
                ),
                _buildDivider(),

                const SizedBox(height: 30),
                Text(
                  AppLocalizations.of(context)!.reminderTimes,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),

                _buildReminderCard("Morning Reminder", "7:00 AM"),
                _buildDivider(),
                _buildReminderCard("Evening Reminder", "8:00 PM"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggle({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 13, color: Colors.black54)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: AppColors.greenColor,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: Colors.grey.shade300,
          ),
        ],
      ),
    );
  }

  Widget _buildReminderCard(String label, String time) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          const Icon(Icons.access_time, color: Colors.black),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5DC), 
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              time,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade300,
    );
  }
}
