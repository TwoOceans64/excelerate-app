import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class LearnerHomeScreen extends StatelessWidget {
  const LearnerHomeScreen({super.key});

  Widget _buildDashboardCard(String title, String subtitle, Color color) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.arrow_forward_ios, color: color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Learner Home"),
        backgroundColor: Colors.deepPurple,
      ),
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

            // Dashboard cards
            _buildDashboardCard(
              "Enrolled Programs",
              "2 Active",
              Colors.deepPurple,
            ),
            _buildDashboardCard(
              "Upcoming Sessions",
              "Flutter Workshop at 3 PM",
              Colors.orange,
            ),
            _buildDashboardCard(
              "Recommended Opportunities",
              "AI & Data Science Internship",
              Colors.blue,
            ),

            const SizedBox(height: 24),
            const Text(
              "Quick Actions",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              onPressed: () =>
                  Navigator.pushNamed(context, '/learnerProgramListing'),
              child: const Text("Go to Program Listing"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
              onPressed: () =>
                  Navigator.pushNamed(context, '/learnerProgramDetails'),
              child: const Text("View Program Details"),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              onPressed: () => Navigator.pushNamed(context, '/profile'),
              child: const Text("Go to Profile"),
            ),
          ],
        ),
      ),
    );
  }
}
