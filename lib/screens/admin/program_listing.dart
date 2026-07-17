import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AdminProgramListingScreen extends StatelessWidget {
  const AdminProgramListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Program Listing")),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ListTile(
              title: const Text("Flutter Virtual Internship"),
              subtitle: const Text("Intermediate • 8 weeks • 75% progress"),
              trailing: ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/adminProgramDetails'),
                child: const Text("View"),
              ),
            ),
            ListTile(
              title: const Text("Prompt Engineering Research Internship"),
              subtitle: const Text("Advanced • 12 weeks • 60% progress"),
              trailing: ElevatedButton(
                onPressed: () =>
                    Navigator.pushNamed(context, '/adminProgramDetails'),
                child: const Text("View"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
