import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// Correct imports with folder paths
import 'admin/dashboard_screen.dart';
import 'admin/program_listing.dart';
import 'admin/program_details.dart';
import 'learner/home_screen.dart';
import 'learner/program_listing.dart';
import 'learner/program_details.dart';
import 'common/profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  // Learner tabs
  final List<Widget> _learnerScreens = const [
    LearnerHomeScreen(),
    LearnerProgramListingScreen(),
    LearnerProgramDetailsScreen(),
    ProfileScreen(),
  ];

  // Admin tabs
  final List<Widget> _adminScreens = const [
    AdminDashboardScreen(),
    AdminProgramListingScreen(),
    AdminProgramDetailsScreen(),
    ProfileScreen(),
  ];

  // Toggle manually for now (true = admin, false = learner)
  final bool isAdmin = false;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = isAdmin ? _adminScreens : _learnerScreens;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: screens[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: "Programs"),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: "Details"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
