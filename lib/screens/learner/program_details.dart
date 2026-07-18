import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class LearnerProgramDetailsScreen extends StatelessWidget {
  final String programId; // ✅ Firestore program document ID
  final String title;
  final String duration;
  final String level;
  final String skills;

  const LearnerProgramDetailsScreen({
    super.key,
    required this.programId,
    required this.title,
    required this.duration,
    required this.level,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.deepPurple),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gradient banner style header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.black.withOpacity(0.2),
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Text(
                "Duration: $duration",
                style: const TextStyle(color: Colors.white),
              ),
              Text(
                "Level: $level",
                style: const TextStyle(color: Colors.white),
              ),
              Text(
                "Skills: $skills",
                style: const TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  minimumSize: const Size.fromHeight(45),
                ),
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/applyForm',
                    arguments: programId, // ✅ Pass programId to ApplyFormScreen
                  );
                },
                child: const Text("Apply Now"),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Saved $title")));
                },
                child: const Text("Save for Later"),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Back to listing
                },
                child: const Text("Back to Programs"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
