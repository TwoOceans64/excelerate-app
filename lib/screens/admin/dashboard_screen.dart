import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Home")),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(child: ListTile(title: const Text("Total Users: 1250"))),
            Card(child: ListTile(title: const Text("Active Programs: 28"))),
            Card(child: ListTile(title: const Text("Upcoming Sessions: 5"))),
            Card(
              child: ListTile(title: const Text("Certifications Issued: 312")),
            ),

            const SizedBox(height: 16),
            const Text(
              "Upcoming Sessions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Card(child: ListTile(title: const Text("Team Meeting at 2:00 PM"))),
            Card(child: ListTile(title: const Text("Rga Sciate Session"))),

            const SizedBox(height: 16),
            const Text(
              "Recommended Opportunities",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Card(
              child: ListTile(
                title: const Text("AI & Data Science Internship"),
              ),
            ),

            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/programListing'),
              child: const Text("Go to Program Listing"),
            ),
          ],
        ),
      ),
    );
  }
}
