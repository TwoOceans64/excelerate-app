import 'package:flutter/material.dart';
import 'screens/learner/login_screen.dart';
import 'screens/learner/home_screen.dart';
import 'screens/learner/program_listing.dart';
import 'screens/learner/program_details.dart';
import 'screens/learner/profile_screen.dart'; // ✅ Learner profile
import 'screens/admin/login_screen.dart';
import 'screens/admin/dashboard_screen.dart';
import 'screens/admin/program_listing.dart';
import 'screens/admin/program_details.dart';
import 'screens/admin/profile_screen.dart'; // ✅ Admin profile
import 'screens/signup_screen.dart';
import 'screens/main_navigation.dart'; // bottom nav wrapper
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Excelerate App',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false, // removes debug banner
      initialRoute: '/learnerLogin',
      routes: {
        // Authentication
        '/learnerLogin': (context) => const LearnerLoginScreen(),
        '/adminLogin': (context) => const AdminLoginScreen(),
        '/signup': (context) => const SignupScreen(),

        // Admin flow
        '/home': (context) => const AdminDashboardScreen(),
        '/adminProgramListing': (context) => const AdminProgramListingScreen(),
        '/adminProgramDetails': (context) => const AdminProgramDetailsScreen(),
        '/adminProfile': (context) =>
            const AdminProfileScreen(), // ✅ Admin profile route
        // Learner flow
        '/learnerHome': (context) => const LearnerHomeScreen(),
        // ✅ Pass a placeholder phone number here
        '/learnerProgramListing': (context) =>
            const LearnerProgramListingScreen(phoneNumber: "000-000-0000"),
        '/learnerProgramDetails': (context) =>
            const LearnerProgramDetailsScreen(
              title: "Flutter Virtual Internship",
              duration: "8 Weeks",
              level: "Intermediate",
              skills: "Learn Flutter, Dart, Firebase",
            ),
        '/learnerProfile': (context) =>
            const LearnerProfileScreen(), // ✅ Learner profile route
        // Main navigation wrapper
        '/mainNav': (context) =>
            const MainNavigation(phoneNumber: "000-000-0000", isAdmin: false),
      },
    );
  }
}
