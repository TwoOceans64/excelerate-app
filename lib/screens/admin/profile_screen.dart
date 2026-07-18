import 'package:flutter/material.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(), // Cancel
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop(); // Close dialog
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/adminLogin',
                (route) => false,
              );
              // ✅ Show snackbar after logout
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("You have logged out successfully"),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text("Log Out"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Profile"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        color: Colors.white,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.deepPurple,
              child: Icon(
                Icons.admin_panel_settings,
                size: 40,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Admin Name",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            Card(
              child: ListTile(
                title: const Text("Total Users Managed"),
                subtitle: const Text("1,250"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Programs Created"),
                subtitle: const Text("28 Active"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Certifications Issued"),
                subtitle: const Text("312"),
              ),
            ),

            const SizedBox(height: 24),
            ElevatedButton(onPressed: () {}, child: const Text("Edit Profile")),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Manage Settings"),
            ),
            TextButton(
              onPressed: () => _confirmLogout(context),
              child: const Text("Log Out"),
            ),
          ],
        ),
      ),
    );
  }
}
