import 'package:flutter/material.dart';

class AdminProgramDetailsScreen extends StatelessWidget {
  final String programId; // ✅ Firestore document ID
  final String title;
  final String duration;
  final String level;
  final String skills;

  const AdminProgramDetailsScreen({
    super.key,
    required this.programId,
    required this.title,
    required this.duration,
    required this.level,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    // Example progress value (0.75 = 75%)
    const double progressValue = 0.75;

    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Program: $title"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text("Program ID: $programId"),
              Text("Duration: $duration"),
              Text("Level: $level"),
              Text("Skills: $skills"),
              const SizedBox(height: 24),

              // Circular progress chart
              Center(
                child: SizedBox(
                  height: 150,
                  width: 150,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: progressValue,
                        strokeWidth: 12,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Colors.deepPurple,
                        ),
                      ),
                      Text(
                        "${(progressValue * 100).toInt()}%",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {
                      // Approve logic here
                    },
                    child: const Text("Approve"),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                    ),
                    onPressed: () {
                      // Edit logic here
                    },
                    child: const Text("Edit"),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                    onPressed: () {
                      // Publish logic here
                    },
                    child: const Text("Publish"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
