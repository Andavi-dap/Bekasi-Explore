import 'package:flutter/material.dart';
import 'home_page.dart';
import 'quiz_page.dart';
import 'profil_page.dart';
import 'map_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => MainPageState();
}

class MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  // 🔥 FUNCTION PINDAH TAB (dipakai drawer)
  void changeTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  // 🔥 BIAR BISA DIAKSES DARI DRAWER
  static MainPageState? of(BuildContext context) {
    return context.findAncestorStateOfType<MainPageState>();
  }

  // 🔥 LIST PAGE
  final List<Widget> pages = [
    const HomePage(),
    const MapPage(),
    const QuizPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],

      // ================= BOTTOM NAV =================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFF0F6E4F),
        unselectedItemColor: Colors.grey.shade600,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: "Map",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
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