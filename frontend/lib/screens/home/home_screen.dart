import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/audio/AudioPage.dart';
import 'package:histoires_prophetes/screens/home/BookMarksPage.dart';
import 'package:histoires_prophetes/screens/home/DownloadsPage.dart';
import 'package:histoires_prophetes/screens/home/OfflinePage.dart';
import 'package:histoires_prophetes/screens/home/StoriesPage.dart';
import 'package:histoires_prophetes/screens/kidsMode/HomeKidsPage.dart';
import 'package:histoires_prophetes/widgets/ContinueReadingCard.dart';
import 'package:histoires_prophetes/widgets/HeaderHome.dart';
import 'package:histoires_prophetes/widgets/KidsBottomNav.dart';
import 'package:histoires_prophetes/widgets/KidsModeNav.dart';
import 'package:histoires_prophetes/widgets/NavigationGrid.dart';
import 'package:histoires_prophetes/widgets/RecentReading.dart';
import 'package:histoires_prophetes/widgets/RecommendedStories.dart';
import 'package:histoires_prophetes/widgets/VerseOfTheDay.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Slightly off-white for premium feel
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(), // Better feel on iOS and Android
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderHome(),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  _SectionHeader(title: AppLocalizations.of(context)!.explore),
                  const SizedBox(height: 16),
                  KidsModeNav(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const KidsBottomNav()),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  NavigationGrid(
                    onBookmarks: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const BookmarksPage()),
                      );
                    },
                    onAudio: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AudioPage()),
                      );
                    },
                    onDownload: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const DownloadsPage()),
                      );
                    },
                    onOffline: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const OfflinePage()),
                      );
                    },
                  ),
                  const SizedBox(height: 32),
                  _SectionHeader(title: AppLocalizations.of(context)!.continueReading),
                  const SizedBox(height: 16),
                  ContinueReadingCard(
                    subtitle: AppLocalizations.of(context)!.storyOfProphetYusuf,
                    progressText: AppLocalizations.of(context)!.chapterPercentComplete("3", "45"),
                    progressValue: 0.45,
                    onPlay: () {},
                  ),
                  const SizedBox(height: 32),
                  VerseOfTheDay(
                    theme: AppLocalizations.of(context)!.gratitude,
                    inspiration: AppLocalizations.of(context)!.inspiredBySulaiman,
                    verse: AppLocalizations.of(context)!.verseWithHardshipEase,
                    reference: AppLocalizations.of(context)!.surahAshSharh946,
                  ),
                  const SizedBox(height: 32),
                  RecommendedStories(
                    onViewAll: () {
                      debugPrint('View All cliqué');
                    },
                    onPlayMusa: () {
                      debugPrint('Musa cliqué');
                    },
                    onPlayIbrahim: () {
                      debugPrint('Ibrahim cliqué');
                    },
                    onPlayIsa: () {
                      debugPrint('Isa cliqué');
                    },
                  ),
                  const SizedBox(height: 32),
                  RecentReading(
                    onViewAll: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const BookmarksPage()),
                      );
                    },
                    items: [
                      RecentReadingItem(
                        title: AppLocalizations.of(context)!.prophetNuhAs,
                        subtitle: AppLocalizations.of(context)!.timeHoursAgo("2"),
                        icon: Icons.bookmark,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const StoriesPage()),
                          );
                        },
                      ),
                      RecentReadingItem(
                        title: AppLocalizations.of(context)!.prophetHudAs,
                        subtitle: AppLocalizations.of(context)!.time1DayAgo,
                        icon: Icons.bookmark_outline,
                        onTap: () {},
                      ),
                      RecentReadingItem(
                        title: AppLocalizations.of(context)!.prophetIbrahimAs,
                        subtitle: AppLocalizations.of(context)!.timeDaysAgo("3"),
                        icon: Icons.bookmark_outline,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 40), // Bottom padding for comfortable scroll
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color(0xFF2D3436),
        letterSpacing: 0.5,
      ),
    );
  }
}

