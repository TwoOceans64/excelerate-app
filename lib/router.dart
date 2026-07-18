import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// Screens
import 'screens/learner/login_screen.dart';
import 'screens/learner/home_screen.dart';
import 'screens/learner/program_listing.dart';
import 'screens/learner/program_details.dart';
import 'screens/learner/profile_screen.dart';
import 'screens/admin/login_screen.dart';
import 'screens/admin/dashboard_screen.dart';
import 'screens/admin/program_listing.dart';
import 'screens/admin/program_details.dart';
import 'screens/admin/profile_screen.dart';
import 'screens/admin/review_applications_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/main_navigation.dart';
import 'screens/admin/add_program_screen.dart';
import 'screens/learner/apply_form_screen.dart';

class AppRouter {
  // ✅ Check if current user is admin
  static Future<bool> _isAdmin() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;
    final doc = await FirebaseFirestore.instance
        .collection('admins')
        .doc(user.uid)
        .get();
    final data = doc.data() ?? {};
    return data['role'] == 'admin';
  }

  // ✅ Check if current user is learner
  static Future<bool> _isLearner() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();
    final data = doc.data() ?? {};
    return data['role'] == 'learner';
  }

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Authentication
      case '/learnerLogin':
        return MaterialPageRoute(builder: (_) => const LearnerLoginScreen());
      case '/adminLogin':
        return MaterialPageRoute(builder: (_) => const AdminLoginScreen());
      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignupScreen());

      // Admin flow (guarded)
      case '/home':
        return _guardedAdminRoute(const AdminDashboardScreen());
      case '/adminProgramListing':
        return _guardedAdminRoute(const AdminProgramListingScreen());
      case '/adminProgramDetails':
        final args = settings.arguments as Map<String, dynamic>;
        return _guardedAdminRoute(
          AdminProgramDetailsScreen(
            programId: args['programId'],
            title: args['title'],
            duration: args['duration'],
            level: args['level'],
            skills: args['skills'],
          ),
        );
      case '/reviewApplications':
        final args = settings.arguments as Map<String, dynamic>;
        return _guardedAdminRoute(
          ReviewApplicationsScreen(
            programId: args['programId'],
            programTitle: args['programTitle'],
          ),
        );
      case '/adminProfile':
        return _guardedAdminRoute(const AdminProfileScreen());
      case '/addProgram':
        return _guardedAdminRoute(const AddProgramScreen());

      // Learner flow (guarded)
      case '/learnerHome':
        return _guardedLearnerRoute(const LearnerHomeScreen());
      case '/learnerProgramListing':
        return _guardedLearnerRoute(const LearnerProgramListingScreen());
      case '/learnerProgramDetails':
        final args = settings.arguments as Map<String, dynamic>;
        return _guardedLearnerRoute(
          LearnerProgramDetailsScreen(
            programId: args['programId'],
            title: args['title'],
            duration: args['duration'],
            level: args['level'],
            skills: args['skills'],
          ),
        );
      case '/applyForm':
        final programId = settings.arguments as String;
        return _guardedLearnerRoute(ApplyFormScreen(programId: programId));
      case '/learnerProfile':
        return _guardedLearnerRoute(const LearnerProfileScreen());

      // Main navigation wrapper
      case '/mainNav':
        return MaterialPageRoute(
          builder: (_) => const MainNavigation(isAdmin: false),
        );

      default:
        return MaterialPageRoute(builder: (_) => const LearnerLoginScreen());
    }
  }

  /// ✅ Helper for admin-only routes
  static MaterialPageRoute _guardedAdminRoute(Widget screen) {
    return MaterialPageRoute(
      builder: (context) => FutureBuilder<bool>(
        future: _isAdmin(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.data == true) {
            return screen;
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacementNamed(context, '/learnerLogin');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Access denied: Admins only"),
                  duration: Duration(seconds: 2),
                ),
              );
            });
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }

  /// ✅ Helper for learner-only routes
  static MaterialPageRoute _guardedLearnerRoute(Widget screen) {
    return MaterialPageRoute(
      builder: (context) => FutureBuilder<bool>(
        future: _isLearner(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.data == true) {
            return screen;
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushReplacementNamed(context, '/adminLogin');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Access denied: Learners only"),
                  duration: Duration(seconds: 2),
                ),
              );
            });
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
