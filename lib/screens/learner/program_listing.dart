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
      appBar: AppBar(title: const Text("Available Internships")),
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
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: internships.length,
                itemBuilder: (context, index) {
                  final program = internships[index];
                  return Card(
                    child: ListTile(
                      title: Text(program["title"]!),
                      subtitle: Text(
                        "${program["duration"]} • ${program["level"]}",
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LearnerProgramDetailsScreen(
                                title: program["title"]!,
                                duration: program["duration"]!,
                                level: program["level"]!,
                                skills: program["skills"]!,
                              ),
                            ),
                          );
                        },
                        child: const Text("Details"),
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
