import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../theme/app_theme.dart';
import '../learner/learner_dashboard.dart'; // ✅ import dashboard
import '../learner/program_listing.dart'; // ✅ import program listing

class LearnerLoginScreen extends StatefulWidget {
  const LearnerLoginScreen({super.key});

  @override
  State<LearnerLoginScreen> createState() => _LearnerLoginScreenState();
}

class _LearnerLoginScreenState extends State<LearnerLoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool loading = false;

  Future<void> _login() async {
    setState(() => loading = true);

    try {
      // ✅ Sign in with Firebase Auth
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );
      final user = userCredential.user;

      if (user != null) {
        // ✅ Check if learner has approved applications
        final snapshot = await FirebaseFirestore.instance
            .collection("applications")
            .where("userId", isEqualTo: user.uid)
            .where("status", isEqualTo: "approved")
            .get();

        if (snapshot.docs.isNotEmpty) {
          // ✅ Redirect to Learner Dashboard
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const LearnerDashboardScreen()),
          );
        } else {
          // ✅ Redirect to Program Listing
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const LearnerProgramListingScreen(),
            ),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Login failed: $e")));
    } finally {
      setState(() => loading = false);
    }
  }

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
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    "Welcome back",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: emailController,
                    decoration: const InputDecoration(labelText: "Email"),
                  ),
                  TextField(
                    controller: passwordController,
                    decoration: const InputDecoration(labelText: "Password"),
                    obscureText: true,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      minimumSize: const Size.fromHeight(45),
                    ),
                    onPressed: loading ? null : _login,
                    child: loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text("Login"),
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
                      Navigator.pushNamed(context, '/adminLogin');
                    },
                    child: const Text("Switch to Admin Login"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
