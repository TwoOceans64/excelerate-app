import 'package:flutter/material.dart';

class AdminProgramDetailsScreen extends StatelessWidget {
  const AdminProgramDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example progress value (0.75 = 75%)
    const double progressValue = 0.75;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Program Details"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Flutter Virtual Internship",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text("Applicants: 120 Candidates"),
              const Text("Duration: 8 Weeks"),
              const Text("Role: Mobile App Engineering Intern"),
              const Text("Key Requirements: Flutter, Dart, Firebase"),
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
