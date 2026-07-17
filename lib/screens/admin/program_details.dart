import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AdminProgramDetailsScreen extends StatelessWidget {
  const AdminProgramDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Program Details")),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Flutter Virtual Internship",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              const SizedBox(height: 8),
              const Text(
                "Applicants: 120 Candidates",
                style: TextStyle(color: Colors.white),
              ),
              const Text(
                "Duration: 8 Weeks",
                style: TextStyle(color: Colors.white),
              ),
              const Text(
                "Role: Mobile App Engineering Intern",
                style: TextStyle(color: Colors.white),
              ),
              const Text(
                "Requirements: Flutter, Dart, Firebase",
                style: TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () {}, child: const Text("Approve")),
              ElevatedButton(onPressed: () {}, child: const Text("Edit")),
              ElevatedButton(onPressed: () {}, child: const Text("Publish")),
            ],
          ),
        ),
      ),
    );
  }
}
