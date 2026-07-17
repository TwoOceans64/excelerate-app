import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class LearnerHomeScreen extends StatelessWidget {
  const LearnerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Learner Home")),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              "Welcome back, Learner!",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            // Quick stats or highlights
            Card(
              child: ListTile(
                title: const Text("Enrolled Programs"),
                subtitle: const Text("2 Active"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Upcoming Sessions"),
                subtitle: const Text("Next: Flutter Workshop at 3 PM"),
              ),
            ),

            const SizedBox(height: 20),

            // Navigation buttons
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/learnerProgramListing'),
              child: const Text("Go to Program Listing"),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, '/learnerProgramDetails'),
              child: const Text("View Program Details"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/profile'),
              child: const Text("Go to Profile"),
            ),
          ],
        ),
      ),
    );
  }
}
