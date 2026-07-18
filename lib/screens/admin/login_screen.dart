import 'package:flutter/material.dart';
import '../main_navigation.dart'; // ✅ import to navigate into admin flow

class AdminLoginScreen extends StatelessWidget {
  const AdminLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Excelerate Admin",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Admin Access Only",
                  style: TextStyle(color: Colors.redAccent),
                ),
                const SizedBox(height: 16),
                TextField(
                  decoration: const InputDecoration(labelText: "Email"),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Password"),
                  obscureText: true,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  onPressed: () {
                    // ✅ Navigate into admin flow
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MainNavigation(
                          phoneNumber: "000-000-0000", // placeholder
                          isAdmin: true,
                        ),
                      ),
                    );
                  },
                  child: const Text("Login"),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/signup');
                  },
                  child: const Text("Don't have an account? Sign up"),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/learnerLogin');
                  },
                  child: const Text("Switch to Learner Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
