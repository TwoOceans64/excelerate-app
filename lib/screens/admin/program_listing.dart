import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../theme/app_theme.dart';

class AdminProgramListingScreen extends StatelessWidget {
  const AdminProgramListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Program Listing"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance.collection('programs').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const Center(child: Text("Error loading programs"));
            }
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final programs = snapshot.data!.docs;

            if (programs.isEmpty) {
              return const Center(child: Text("No programs available"));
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
                  child: ListTile(
                    title: Text(data["title"] ?? "Untitled"),
                    subtitle: Text(
                      "${data["level"] ?? ""} • ${data["duration"] ?? ""}",
                    ),
                    trailing: Wrap(
                      spacing: 8,
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/adminProgramDetails',
                              arguments: {
                                'programId': program.id,
                                'title': data['title'] ?? '',
                                'duration': data['duration'] ?? '',
                                'level': data['level'] ?? '',
                                'skills': data['skills'] ?? '',
                              },
                            );
                          },
                          child: const Text("Edit"),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              '/reviewApplications',
                              arguments: {
                                'programId': program.id,
                                'programTitle': data['title'] ?? '',
                              },
                            );
                          },
                          child: const Text("Applications"),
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
    );
  }
}
