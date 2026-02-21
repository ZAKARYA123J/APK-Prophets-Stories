import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/favorite/favorite_screen.dart';
import 'package:histoires_prophetes/screens/home/SearchPage.dart';
import 'package:histoires_prophetes/screens/notification/NotificationPage.dart';

class HeaderHome extends StatelessWidget {
  const HeaderHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.greenColor,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 40,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppLocalizations.of(context)!.helloAmir,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AppLocalizations.of(context)!.discoverAndLearn,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),

              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 24), 
                  Row(
                    children: [
                      _StatCard(icon: Icons.monetization_on, value: '0'),
                      const SizedBox(width: 8),
                      _StatCard(icon: Icons.star, value: '0'),
                      const SizedBox(width: 8),
                      _StatCard(icon: Icons.savings, value: '0'),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(AppLocalizations.of(context)!.coins, style: const TextStyle(color: Colors.white)),
                      const SizedBox(width: 24),
                      Text(AppLocalizations.of(context)!.badges, style: const TextStyle(color: Colors.white)),
                      const SizedBox(width: 24),
                      Text(AppLocalizations.of(context)!.aiCoins, style: const TextStyle(color: Colors.white)),
                    ],
                  )
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
          children: [
            Expanded(
              flex: 6,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SearchPage()),
                  );
                },
                child: AbsorbPointer(
                  child: TextField(
                    style: const TextStyle(color: Colors.grey),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: AppLocalizations.of(context)!.searchForStoryProphets,
                      hintStyle: const TextStyle(color: Colors.grey),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              flex: 1,
              child: IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.white, size: 24),
                onPressed: () { Navigator.push( context, MaterialPageRoute( builder: (context) => const FavoriteScreen(), ), ); },
              ),
            ),
            Expanded(
              flex: 1,
              child: IconButton(
                icon: const Icon(Icons.notifications_none, color: Colors.white, size: 24),
                onPressed: () { Navigator.push( context, MaterialPageRoute( builder: (context) => const NotificationPage(), ), ); },
              ),
            ),
          ],
        ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;

  const _StatCard({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5DC),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.amber, size: 20),
          const SizedBox(width: 4),
          Text(
            value,
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.amber),
          ),
        ],
      ),
    );
  }
}
