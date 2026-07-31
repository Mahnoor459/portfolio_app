import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../stores/navigation_store.dart';
import 'home_screen.dart';
import 'about_screen.dart';
import 'projects_screen.dart';
import 'contact_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final NavigationStore navigationStore = NavigationStore();

  void _onTabTapped(int index) {
    navigationStore.setIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(
        onTabSwitch: (index) {
          navigationStore.setIndex(index);
        },
      ),
      const AboutScreen(),
      const ProjectsScreen(),
      const ContactScreen(),
    ];

    return Observer(
      builder: (_) => Scaffold(
        body: screens[navigationStore.currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navigationStore.currentIndex,
          onTap: _onTabTapped,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF0F141C),
          unselectedItemColor: const Color(0xFF94A3B8),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'About',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.work_outline),
              activeIcon: Icon(Icons.work),
              label: 'Work',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.mail_outline),
              activeIcon: Icon(Icons.mail),
              label: 'Contact',
            ),
          ],
        ),
      ),
    );
  }
}