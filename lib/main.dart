import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'theme/app_theme.dart';
import 'router.dart'; // ✅ Import the centralized router

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyDgWvC2FOtrdlYPY31M1122MwOF20OczzY",
      authDomain: "excelerate-app-df201.firebaseapp.com",
      projectId: "excelerate-app-df201",
      storageBucket: "excelerate-app-df201.appspot.com", // ✅ fixed value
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
      debugShowCheckedModeBanner: false,
      initialRoute: '/learnerLogin', // ✅ default entry point
      onGenerateRoute: AppRouter.generateRoute, // ✅ use router.dart
    );
  }
}
