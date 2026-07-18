import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import '../../theme/app_theme.dart';
import 'dart:io';

class LearnerProfileScreen extends StatefulWidget {
  const LearnerProfileScreen({super.key});

  @override
  State<LearnerProfileScreen> createState() => _LearnerProfileScreenState();
}

class _LearnerProfileScreenState extends State<LearnerProfileScreen> {
  Future<Map<String, dynamic>?> _fetchUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();
    return doc.data();
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to log out?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/learnerLogin',
                (route) => false,
              );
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

  void _editProfile(Map<String, dynamic> data) {
    final fullNameController = TextEditingController(
      text: data['fullName'] ?? '',
    );
    final surnameController = TextEditingController(
      text: data['surname'] ?? '',
    );
    final phoneController = TextEditingController(
      text: data['phoneNumber'] ?? '',
    );

    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Edit Profile"),
        content: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: fullNameController,
                  decoration: const InputDecoration(labelText: "Full Name"),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? "Full name cannot be empty"
                      : null,
                ),
                TextFormField(
                  controller: surnameController,
                  decoration: const InputDecoration(labelText: "Surname"),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? "Surname cannot be empty"
                      : null,
                ),
                TextFormField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: "Phone Number"),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Phone number cannot be empty";
                    }
                    final digitsOnly = RegExp(r'^[0-9]+$');
                    if (!digitsOnly.hasMatch(value.trim())) {
                      return "Phone number must contain only digits";
                    }
                    if (value.trim().length < 7) {
                      return "Phone number too short";
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                final user = FirebaseAuth.instance.currentUser;
                if (user != null) {
                  await FirebaseFirestore.instance
                      .collection('users')
                      .doc(user.uid)
                      .update({
                        'fullName': fullNameController.text.trim(),
                        'surname': surnameController.text.trim(),
                        'phoneNumber': phoneController.text.trim(),
                      });
                }
                Navigator.of(ctx).pop();
                setState(() {}); // Refresh profile
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Profile updated successfully")),
                );
              }
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  Future<void> _uploadProfilePicture() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile == null) return;

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final file = File(pickedFile.path);
    final storageRef = FirebaseStorage.instance.ref().child(
      'profile_pics/${user.uid}.jpg',
    );

    await storageRef.putFile(file);
    final downloadUrl = await storageRef.getDownloadURL();

    await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
      'profilePic': downloadUrl,
    });

    setState(() {}); // Refresh profile
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Profile picture updated")));
  }

  Future<void> _deleteProfilePicture() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    // Remove from Firebase Storage
    final storageRef = FirebaseStorage.instance.ref().child(
      'profile_pics/${user.uid}.jpg',
    );
    try {
      await storageRef.delete();
    } catch (_) {
      // ignore if file doesn't exist
    }

    // Remove from Firestore
    await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
      'profilePic': FieldValue.delete(),
    });

    setState(() {}); // Refresh profile
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Profile picture removed")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Learner Profile"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: FutureBuilder<Map<String, dynamic>?>(
          future: _fetchUserData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (!snapshot.hasData || snapshot.data == null) {
              return const Center(child: Text("No profile data found"));
            }

            final data = snapshot.data!;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white,
                  backgroundImage: data['profilePic'] != null
                      ? NetworkImage(data['profilePic'])
                      : null,
                  child: data['profilePic'] == null
                      ? const Icon(Icons.person, size: 40)
                      : null,
                ),
                const SizedBox(height: 12),
                Text(
                  "${data['fullName'] ?? ''} ${data['surname'] ?? ''}",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Phone: ${data['phoneNumber'] ?? ''}",
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
                Text(
                  "Email: ${data['email'] ?? ''}",
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 24),

                Card(
                  child: ListTile(
                    title: const Text("Enrolled Programs"),
                    subtitle: const Text("2 Active"),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text("Certifications Earned"),
                    subtitle: const Text("1 Completed"),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: const Text("Upcoming Sessions"),
                    subtitle: const Text("Next: Flutter Workshop"),
                  ),
                ),

                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => _editProfile(data),
                  child: const Text("Edit Profile"),
                ),
                ElevatedButton(
                  onPressed: _uploadProfilePicture,
                  child: const Text("Upload Profile Picture"),
                ),
                ElevatedButton(
                  onPressed: _deleteProfilePicture,
                  child: const Text("Delete Profile Picture"),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("View Progress"),
                ),
                TextButton(
                  onPressed: () => _confirmLogout(context),
                  child: const Text("Log Out"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
