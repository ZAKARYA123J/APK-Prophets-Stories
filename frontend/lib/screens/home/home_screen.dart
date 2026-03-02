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
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const HeaderHome(),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  KidsModeNav(
                    onTap: () {  Navigator.push( context, MaterialPageRoute(builder: (context) =>const KidsBottomNav()), ); },
                  ),
                  const SizedBox(height: 30),
                  NavigationGrid(
                    onBookmarks: () { Navigator.push( context, MaterialPageRoute(builder: (context) => const BookmarksPage()),);},
                    onAudio: () { Navigator.push( context, MaterialPageRoute(builder: (context) => const AudioPage()),);},
                    onDownload: () { Navigator.push( context, MaterialPageRoute(builder: (context) => const DownloadsPage()),);},
                    onOffline: () { Navigator.push( context, MaterialPageRoute(builder: (context) => const OfflinePage()),);},
                  ),
                  const SizedBox(height: 30),

                  ContinueReadingCard(
                    subtitle: AppLocalizations.of(context)!.storyOfProphetYusuf,
                    progressText: AppLocalizations.of(context)!.chapterPercentComplete("3", "45"),
                    progressValue: 0.45,
                    onPlay: () {},
                  ),
                  const SizedBox(height: 30),
                  VerseOfTheDay(
                    theme: AppLocalizations.of(context)!.gratitude,
                    inspiration: AppLocalizations.of(context)!.inspiredBySulaiman,
                    verse: AppLocalizations.of(context)!.verseWithHardshipEase,
                    reference: AppLocalizations.of(context)!.surahAshSharh946,
                  ),
                  const SizedBox(height: 24),
                  RecommendedStories(
                    onViewAll: () {
                      debugPrint('View All cliqué (page à venir)');
                    },
                    onPlayMusa: () {
                      debugPrint('Musa cliqué (page à venir)');
                    },
                    onPlayIbrahim: () {
                      debugPrint('Ibrahim cliqué (page à venir)');
                    },
                    onPlayIsa: () {
                      debugPrint('Isa cliqué (page à venir)');
                    },
                  ),
                  const SizedBox(height: 24),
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

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
