import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../notification/notification_screen.dart';
import '../work/work_screen.dart';
import '../profile/profile_screen.dart';
import 'widgets/main_app_bar.dart';
import 'widgets/main_bottom_nav.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // giữ trạng thái từng tab
  final List<Widget> _screens = [
    const HomeScreen(key: PageStorageKey('home')),
    const NotificationScreen(key: PageStorageKey('notification')),
    const WorkScreen(key: PageStorageKey('work')),
    const ProfileScreen(key: PageStorageKey('profile')),
  ];

  final List<String> _titles = const [
    'TRANG CHỦ',
    'THÔNG BÁO',
    'CÔNG VIỆC',
    'CÁ NHÂN',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ===== BODY =====
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 5, 26, 35), Color.fromARGB(255, 15, 38, 46)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              // scale + fade
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.9, end: 1.0).animate(animation),
                  child: child,
                ),
              );
            },
            child: _screens[_currentIndex],
          ),
        ),
      ),

      // ===== APP BAR =====
      appBar: MainAppBar(title: _titles[_currentIndex]),

      // ===== BOTTOM NAV =====
      bottomNavigationBar: MainBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (_currentIndex != index) {
            setState(() => _currentIndex = index);
          }
        },
      ),
    );
  }
}
