import 'package:flutter/material.dart';
import 'screens/learner/login_screen.dart';
import 'screens/admin/login_screen.dart';
import 'screens/signup_screen.dart';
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
      theme: AppTheme.lightTheme, // from your app_theme.dart
      initialRoute: '/learnerLogin', // start here
      routes: {
        '/learnerLogin': (context) => const LearnerLoginScreen(),
        '/adminLogin': (context) => const AdminLoginScreen(),
        '/signup': (context) => const SignupScreen(),
      },
    );
  }
}
