import 'package:flutter/material.dart';

class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Settings"),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(leading: Icon(Icons.group), title: Text("Manage Users")),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("System Preferences"),
          ),
          ListTile(
            leading: Icon(Icons.security),
            title: Text("Security Settings"),
          ),
        ],
      ),
    );
  }
}
