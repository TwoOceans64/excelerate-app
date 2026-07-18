import 'package:flutter/material.dart';

class LearnerSettingsScreen extends StatelessWidget {
  const LearnerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Learner Settings"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(leading: Icon(Icons.lock), title: Text("Change Password")),
          ListTile(
            leading: Icon(Icons.notifications),
            title: Text("Notification Preferences"),
          ),
          ListTile(
            leading: Icon(Icons.privacy_tip),
            title: Text("Privacy Settings"),
          ),
        ],
      ),
    );
  }
}
