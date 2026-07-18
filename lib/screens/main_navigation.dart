import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// Correct imports with folder paths
import 'admin/dashboard_screen.dart';
import 'admin/program_listing.dart';
import 'admin/program_details.dart';
import 'admin/profile_screen.dart'; // ✅ Admin profile
import 'admin/settings_screen.dart'; // ✅ Admin settings
import 'learner/home_screen.dart';
import 'learner/program_listing.dart';
import 'learner/program_details.dart';
import 'learner/profile_screen.dart'; // ✅ Learner profile
import 'learner/settings_screen.dart'; // ✅ Learner settings

class MainNavigation extends StatefulWidget {
  final bool isAdmin; // ✅ determines which flow to show

  const MainNavigation({super.key, required this.isAdmin});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  late final List<Widget> _learnerScreens;

  @override
  void initState() {
    super.initState();
    _learnerScreens = [
      const LearnerHomeScreen(),
      const LearnerProgramListingScreen(),
      const LearnerProgramDetailsScreen(
        programId: "TEST_PROGRAM_ID", // ✅ placeholder programId
        title: "Flutter Virtual Internship",
        duration: "8 Weeks",
        level: "Intermediate",
        skills: "Learn Flutter, Dart, Firebase",
      ),
      const LearnerProfileScreen(), // ✅ learner profile
      const LearnerSettingsScreen(), // ✅ learner settings
    ];
  }

  // Admin tabs
  final List<Widget> _adminScreens = const [
    AdminDashboardScreen(),
    AdminProgramListingScreen(),
    AdminProgramDetailsScreen(
      programId: "TEST_PROGRAM_ID", // ✅ placeholder programId
      title: "Flutter Virtual Internship",
      duration: "8 Weeks",
      level: "Intermediate",
      skills: "Learn Flutter, Dart, Firebase",
    ),
    AdminProfileScreen(), // ✅ admin profile
    AdminSettingsScreen(), // ✅ admin settings
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Use widget.isAdmin to decide which set of screens
    final screens = widget.isAdmin ? _adminScreens : _learnerScreens;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.deepPurple,
      ),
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
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ), // ✅ new tab
        ],
      ),
    );
  }
}
