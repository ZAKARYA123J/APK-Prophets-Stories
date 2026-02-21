import 'package:flutter/material.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/widgets/HomeKidsHeader.dart';
import 'package:histoires_prophetes/widgets/KidsStories.dart';
import 'package:histoires_prophetes/widgets/kidsLearningProgressCard.dart';

class HomeKidsPage extends StatelessWidget {
  const HomeKidsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> stories = [ KidsStories()];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeKidsHeader(coins: 0),
          const SizedBox(height: 40),

          KidsLearningProgressCard(
            title: AppLocalizations.of(context)!.prophetIbrahimAsAndTheBigTest,
            progress: 0.45,
            onTap: () => debugPrint("Continue Ibrahim"),
            leading: Image.asset("assets/images/image13.png", width: 32, height: 27),
          ),
          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              AppLocalizations.of(context)!.recommendedStories,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Expanded(
            child: stories.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.noStoryYet,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppLocalizations.of(context)!.tapAnyStoryBelowToBegin,
                          style: const TextStyle(
                            fontSize: 15,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    children: stories,
                  ),
          ),
        ],
      ),
    );
  }
}
