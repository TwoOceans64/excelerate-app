import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class LearnerProfileScreen extends StatelessWidget {
  const LearnerProfileScreen({super.key});

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(), // Cancel
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop(); // Close dialog
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/learnerLogin',
                (route) => false,
              );
              // ✅ Show snackbar after logout
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("You have logged out successfully"),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text("Log Out"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Learner Profile"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 40),
            ),
            const SizedBox(height: 12),
            const Text(
              "Learner Name",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            Card(
              child: ListTile(
                title: const Text("Enrolled Programs"),
                subtitle: const Text("2 Active"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Certifications Earned"),
                subtitle: const Text("1 Completed"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Upcoming Sessions"),
                subtitle: const Text("Next: Flutter Workshop"),
              ),
            ),

            const SizedBox(height: 24),
            ElevatedButton(onPressed: () {}, child: const Text("Edit Profile")),
            ElevatedButton(
              onPressed: () {},
              child: const Text("View Progress"),
            ),
            TextButton(
              onPressed: () => _confirmLogout(context),
              child: const Text("Log Out"),
            ),
          ],
        ),
      ),
    );
  }
}
