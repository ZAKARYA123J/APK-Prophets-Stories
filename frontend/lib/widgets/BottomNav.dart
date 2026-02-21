import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/l10n/app_localizations.dart';
import 'package:histoires_prophetes/screens/duaa/duaa_screen.dart';
import 'package:histoires_prophetes/screens/favorite/favorite_screen.dart';
import 'package:histoires_prophetes/screens/gamification/gamification_screen.dart';
import 'package:histoires_prophetes/screens/home/home_screen.dart';
import 'package:histoires_prophetes/screens/profile/ProfileScreen.dart';


class BottomNav extends StatefulWidget {
  @override
  _BottomNavState createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    DuaaScreen(),
    FavoriteScreen(),
    GamificationScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Color _getIconColor(int index) {
    return _selectedIndex == index ? AppColors.yellowColor : AppColors.greyColor;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.yellowColor,
        unselectedItemColor: AppColors.greyColor,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: _getIconColor(0)),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book, color: _getIconColor(1)),
            label: l10n.dua,
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _selectedIndex == 2 ? AppColors.yellowColor : AppColors.beigeColor,
              ),
              child: Icon(
                Icons.auto_awesome,
                color: _selectedIndex == 2 ? Colors.white : Colors.black,
              ),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.emoji_events, color: _getIconColor(3)),
            label: l10n.gamification,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: _getIconColor(4)),
            label: l10n.profile,
          ),
        ],
      ),
    );
  }
}
