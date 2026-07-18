import 'package:flutter/material.dart';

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
        color: Colors.white,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                title: const Text("Flutter Virtual Internship"),
                subtitle: const Text("Intermediate • 8 Weeks • 75% progress"),
                trailing: Wrap(
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/adminProgramDetails');
                      },
                      child: const Text("Edit"),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () {
                        // Add publish logic here
                      },
                      child: const Text("Publish"),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Prompt Engineering Research Internship"),
                subtitle: const Text("Advanced • 12 Weeks • 60% progress"),
                trailing: Wrap(
                  spacing: 8,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/adminProgramDetails');
                      },
                      child: const Text("Edit"),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () {
                        // Add publish logic here
                      },
                      child: const Text("Publish"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
