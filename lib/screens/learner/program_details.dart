import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class LearnerProgramDetailsScreen extends StatelessWidget {
  final String title;
  final String duration;
  final String level;
  final String skills;

  const LearnerProgramDetailsScreen({
    super.key,
    required this.title,
    required this.duration,
    required this.level,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 20, color: Colors.white),
              ),
              const SizedBox(height: 8),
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
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Applied for $title")));
                },
                child: const Text("Apply"),
              ),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Saved $title")));
                },
                child: const Text("Save"),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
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
