import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class LearnerLoginScreen extends StatelessWidget {
  const LearnerLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Welcome back", style: TextStyle(fontSize: 20)),
                  TextField(
                    decoration: const InputDecoration(labelText: "Email"),
                  ),
                  TextField(
                    decoration: const InputDecoration(labelText: "Password"),
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: () {}, child: const Text("Login")),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
