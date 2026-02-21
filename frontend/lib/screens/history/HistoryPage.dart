import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  bool showStories = true;
  String selectedFilter = "All";

  final List<HistoryItem> historyStories = [
    HistoryItem(
      title: 'Prophet Nuh (AS)',
      subtitle: 'The Builder of the Ark',
      icon: Icons.person,
      onTap: () {},
      date: DateTime.now(), 
    ),
    HistoryItem(
      title: 'Prophet Hud (AS)',
      subtitle: 'Messenger to ʿĀd',
      icon: Icons.person,
      onTap: () {},
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    HistoryItem(
      title: 'Prophet Isa (AS)',
      subtitle: 'The Spirit of Allah',
      icon: Icons.person,
      onTap: () {},
      date: DateTime.now().subtract(const Duration(days: 7)), 
    ),
    HistoryItem(
      title: 'Prophet Ibrahim (AS)',
      subtitle: 'The Friend of Allah',
      icon: Icons.person,
      onTap: () {},
      date: DateTime.now().subtract(const Duration(days: 10)),
    ),
    HistoryItem(
      title: 'Prophet Musa (AS)',
      subtitle: 'The Chosen Messenger',
      icon: Icons.person,
      onTap: () {},
      date: DateTime.now().subtract(const Duration(days: 20)),
    ),
  ];

  final List<HistoryItem> historyDuas = [
    HistoryItem(
      title: 'Dua for Patience',
      subtitle: 'From Surah Al-Baqarah',
      icon: Icons.favorite_border,
      onTap: () {},
      date: DateTime.now(),
    ),
    HistoryItem(
      title: 'Dua for Protection',
      subtitle: 'From Surah Al-Falaq',
      icon: Icons.favorite_border,
      onTap: () {},
      date: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          titlePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Spacer(),
              Text(
                AppLocalizations.of(context)!.filterHistory,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.black),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildFilterOption(context, "All"),
              _buildFilterOption(context, "Today"),
              _buildFilterOption(context, "This Week"),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterOption(BuildContext context, String option) {
    final l10n = AppLocalizations.of(context)!;
    final label = option == "All" ? l10n.all : option == "Today" ? l10n.today : l10n.thisWeek;
    return ListTile(
      leading: const Icon(Icons.filter_list, color: Colors.black),
      title: Text(
        label,
        style: TextStyle(
          color: selectedFilter == option ? AppColors.greenColor : Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: selectedFilter == option
          ? const Icon(Icons.check_circle, color: AppColors.greenColor)
          : null,
      onTap: () {
        setState(() => selectedFilter = option);
        Navigator.of(context).pop();
      },
    );
  }

  List<HistoryItem> _getFilteredItems(List<HistoryItem> items) {
    if (selectedFilter == "All") return items;

    final now = DateTime.now();

    if (selectedFilter == "Today") {
      return items.where((item) =>
        item.date.year == now.year &&
        item.date.month == now.month &&
        item.date.day == now.day
      ).toList();
    }

    if (selectedFilter == "This Week") {
      final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      final endOfWeek = startOfWeek.add(const Duration(days: 6));
      return items.where((item) =>
        item.date.isAfter(startOfWeek) && item.date.isBefore(endOfWeek.add(const Duration(days: 1)))
      ).toList();
    }

    return items;
  }

  @override
  Widget build(BuildContext context) {
    final items = showStories ? historyStories : historyDuas;
    final filteredItems = _getFilteredItems(items);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: AppLocalizations.of(context)!.history,
              subtitle: '',
              onBack: () => Navigator.pop(context),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppLocalizations.of(context)!.recentlyViewedStoriesDuas,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () { setState(() { historyStories.clear(); historyDuas.clear(); }); },
                  child: Text(
                    AppLocalizations.of(context)!.clearAll,
                    style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.greenColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: _showFilterDialog,
                  icon: const Icon(Icons.filter_list, color: Colors.white),
                  label: Row(
                    children: [
                      Text(
                        selectedFilter == "All" ? AppLocalizations.of(context)!.all : selectedFilter == "Today" ? AppLocalizations.of(context)!.today : AppLocalizations.of(context)!.thisWeek,
                        style: const TextStyle(color: Colors.white),
                      ),
                      const Icon(Icons.arrow_drop_down, color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => showStories = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: showStories ? AppColors.greenColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.stories,
                            style: TextStyle(
                              color: showStories ? Colors.white : Colors.black54,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => showStories = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: !showStories ? AppColors.greenColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            AppLocalizations.of(context)!.duas,
                            style: TextStyle(
                              color: !showStories ? Colors.white : Colors.black54,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return HistoryCard(
                  title: item.title,
                  subtitle: item.subtitle,
                  icon: item.icon,
                  onTap: item.onTap,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class HistoryItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final DateTime date; 

  HistoryItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    required this.date,
  });
}

class HistoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const HistoryCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.greenColor, size: 28),
            const SizedBox(width: 12),
            Expanded(
                child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
