import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/RecentReading.dart';
import 'package:histoires_prophetes/widgets/Header.dart';

class BookmarksPage extends StatefulWidget {
  const BookmarksPage({super.key});

  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends State<BookmarksPage> {
  bool showStories = true;

  List<RecentReadingItem> _bookmarkedStories(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return [
      RecentReadingItem(
        title: l10n.storyOfProphetYusuf,
        subtitle: '${l10n.chapter} 3 • ${l10n.time1DayAgo}',
        icon: Icons.bookmark_border,
        onTap: () => debugPrint("Tapped Yusuf Story"),
      ),
      RecentReadingItem(
        title: l10n.storyOfProphetMusa,
        subtitle: '${l10n.chapter} 1 • ${l10n.timeDaysAgo(2)}',
        icon: Icons.bookmark_border,
        onTap: () => debugPrint("Tapped Musa Story"),
      ),
      RecentReadingItem(
        title: l10n.storyOfProphetNuh,
        subtitle: '${l10n.chapter} 3 • ${l10n.timeDaysAgo(3)}',
        icon: Icons.bookmark_border,
        onTap: () => debugPrint("Tapped Nuh Story"),
      ),
      RecentReadingItem(
        title: l10n.storyOfProphetHud,
        subtitle: '${l10n.chapter} 3 • ${l10n.timeDaysAgo(4)}',
        icon: Icons.bookmark_border,
        onTap: () => debugPrint("Tapped Hud Story"),
      ),
      RecentReadingItem(
        title: l10n.storyOfProphetIsa,
        subtitle: '${l10n.chapter} 3 • ${l10n.timeDaysAgo(6)}',
        icon: Icons.bookmark_border,
        onTap: () => debugPrint("Tapped Isa Story"),
      ),
    ];
  }

  final List<RecentReadingItem> bookmarkedQuestions = [
    RecentReadingItem(
      title: 'Question about Prophet Yusuf',
      subtitle: 'Answered • 2 days ago',
      icon: Icons.help_outline,
      onTap: () {
        debugPrint("Tapped Yusuf Question");
      },
    ),
    RecentReadingItem(
      title: 'Question about Prophet Musa',
      subtitle: 'Unanswered • 4 days ago',
      icon: Icons.help_outline,
      onTap: () {
        debugPrint("Tapped Musa Question");
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Header(
              title: AppLocalizations.of(context)!.bookmarks,
              subtitle: '',
              onBack: () => Navigator.pop(context),
            ),
            const SizedBox(height: 24),

            // Toggle Stories / Questions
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
                            AppLocalizations.of(context)!.questions,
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

            // List of Bookmarks
            Builder(
              builder: (context) {
                final stories = _bookmarkedStories(context);
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: showStories
                      ? stories.length
                      : bookmarkedQuestions.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = showStories
                        ? stories[index]
                        : bookmarkedQuestions[index];
                    return _ReadingCard(
                      title: item.title,
                      subtitle: item.subtitle,
                      icon: item.icon,
                      onTap: item.onTap,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ReadingCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ReadingCard({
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
                  Text(title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          color: Colors.black54, fontSize: 13)),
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
