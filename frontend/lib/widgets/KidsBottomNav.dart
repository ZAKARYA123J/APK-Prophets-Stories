import 'package:flutter/material.dart';
import 'package:histoires_prophetes/constants/colors.dart';
import 'package:histoires_prophetes/screens/home/StoriesPage.dart';
import 'package:histoires_prophetes/screens/home/home_screen.dart';
import 'package:histoires_prophetes/screens/kidsMode/HomeKidsPage.dart';
import 'package:histoires_prophetes/screens/kidsMode/KidsQuizPage.dart';
import 'package:histoires_prophetes/screens/kidsMode/KidsStoriesPage.dart';
import 'package:histoires_prophetes/screens/profile/ProfileScreen.dart';

class KidsBottomNav extends StatefulWidget {
  const KidsBottomNav({super.key});

  @override
  State<KidsBottomNav> createState() => _KidsBottomNavState();
}

class _KidsBottomNavState extends State<KidsBottomNav> {
  int selectedIndex = 0;


  final List<Widget> pages = [
    HomeKidsPage(), 
    KidsStoriesPage(),
    KidsQuizPage(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.yellowColor,
        unselectedItemColor: Colors.black54,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Stories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.help_outline),
            label: "Quiz",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
