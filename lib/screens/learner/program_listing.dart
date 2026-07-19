import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../theme/app_theme.dart';
import 'program_details.dart'; // import the details screen

class LearnerProgramListingScreen extends StatelessWidget {
  const LearnerProgramListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
            // Filter chips (static for now, can be wired later)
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

            // Program cards from Firestore
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('programs')
                    .where(
                      "status",
                      isEqualTo: "active",
                    ) // ✅ only active internships
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return const Center(child: Text("Error loading programs"));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final programs = snapshot.data!.docs;

                  if (programs.isEmpty) {
                    return const Center(
                      child: Text("No active internships available"),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: programs.length,
                    itemBuilder: (context, index) {
                      final program = programs[index];
                      final data = program.data() as Map<String, dynamic>;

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
                                data["title"] ?? "Untitled",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "${data["duration"] ?? "Unknown"} • ${data["level"] ?? "N/A"}",
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "Skills: ${data["skills"] ?? "Not specified"}",
                              ),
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
                                              programId:
                                                  program.id, // ✅ Firestore ID
                                              title:
                                                  data["title"] ?? "Untitled",
                                              duration:
                                                  data["duration"] ?? "Unknown",
                                              level: data["level"] ?? "N/A",
                                              skills:
                                                  data["skills"] ??
                                                  "Not specified",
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
