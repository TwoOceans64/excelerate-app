import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Screens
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
import 'screens/admin/review_applications_screen.dart'; // ✅ new import
import 'screens/signup_screen.dart';
import 'screens/main_navigation.dart'; // bottom nav wrapper
import 'screens/admin/add_program_screen.dart'; // ✅ New Add Program screen
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDgWvC2FOtrdlYPY31M1122MwOF20OczzY",
      authDomain: "excelerate-app-df201.firebaseapp.com",
      projectId: "excelerate-app-df201",
      storageBucket: "excelerate-app-df201.firebasestorage.app",
      messagingSenderId: "98546363956",
      appId: "1:98546363956:web:e17d01bfc45fb465222461",
      measurementId: "G-B6DD0JDWT6",
    ),
  );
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
        '/adminProgramDetails': (context) {
          final args =
              ModalRoute.of(context)!.settings.arguments
                  as Map<String, dynamic>;
          return AdminProgramDetailsScreen(
            programId: args['programId'],
            title: args['title'],
            duration: args['duration'],
            level: args['level'],
            skills: args['skills'],
          );
        },
        '/reviewApplications': (context) {
          final args =
              ModalRoute.of(context)!.settings.arguments
                  as Map<String, dynamic>;
          return ReviewApplicationsScreen(
            programId: args['programId'],
            programTitle: args['programTitle'],
          );
        },
        '/adminProfile': (context) => const AdminProfileScreen(),
        '/addProgram': (context) => const AddProgramScreen(),

        // Learner flow
        '/learnerHome': (context) => const LearnerHomeScreen(),
        '/learnerProgramListing': (context) =>
            const LearnerProgramListingScreen(phoneNumber: "000-000-0000"),
        '/learnerProgramDetails': (context) {
          final args =
              ModalRoute.of(context)!.settings.arguments
                  as Map<String, dynamic>;
          return LearnerProgramDetailsScreen(
            programId: args['programId'],
            title: args['title'],
            duration: args['duration'],
            level: args['level'],
            skills: args['skills'],
          );
        },
        '/learnerProfile': (context) => const LearnerProfileScreen(),

        // Main navigation wrapper
        '/mainNav': (context) =>
            const MainNavigation(phoneNumber: "000-000-0000", isAdmin: false),
      },
    );
  }
}
