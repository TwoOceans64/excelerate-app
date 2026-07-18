import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'program_details.dart'; // import the details screen

class LearnerProgramListingScreen extends StatelessWidget {
  final String phoneNumber;
  const LearnerProgramListingScreen({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    final internships = [
      {
        "title": "Flutter Virtual Internship",
        "duration": "8 weeks",
        "level": "Intermediate",
        "skills": "Learn Flutter, Dart, Firebase",
      },
      {
        "title": "Prompt Engineering Research Internship",
        "duration": "12 weeks",
        "level": "Advanced",
        "skills": "AI Prompt Engineering, Research, Workflow Automation",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Internships"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Display the phone number at the top
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Your phone: $phoneNumber",
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Filter chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                children: const [
                  Chip(label: Text("Category")),
                  Chip(label: Text("Level")),
                  Chip(label: Text("Duration")),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Program cards
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: internships.length,
                itemBuilder: (context, index) {
                  final program = internships[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            program["title"]!,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text("${program["duration"]} • ${program["level"]}"),
                          const SizedBox(height: 8),
                          Text("Skills: ${program["skills"]}"),
                          const SizedBox(height: 12),
                          Align(
                            alignment: Alignment.centerRight,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        LearnerProgramDetailsScreen(
                                          title: program["title"]!,
                                          duration: program["duration"]!,
                                          level: program["level"]!,
                                          skills: program["skills"]!,
                                        ),
                                  ),
                                );
                              },
                              child: const Text("View Details"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
