import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen> {
  Future<Map<String, dynamic>> _fetchAdminData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return {};

    final adminDoc = await FirebaseFirestore.instance
        .collection('admins')
        .doc(user.uid)
        .get();
    final adminData = adminDoc.data() ?? {};

    // ✅ Navigation guard: redirect if not admin
    if (adminData['role'] != 'admin') {
      Future.microtask(() {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/learnerLogin',
          (route) => false,
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Access denied: Admins only"),
            duration: Duration(seconds: 2),
          ),
        );
      });
      return {};
    }

    // ✅ Fetch dynamic statistics only for admins
    final usersCount =
        (await FirebaseFirestore.instance.collection('users').get())
            .docs
            .length;
    final programsCount =
        (await FirebaseFirestore.instance.collection('programs').get())
            .docs
            .length;
    final certificationsCount =
        (await FirebaseFirestore.instance.collection('certifications').get())
            .docs
            .length;

    return {
      ...adminData,
      'usersCount': usersCount,
      'programsCount': programsCount,
      'certificationsCount': certificationsCount,
    };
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
                '/adminLogin',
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
    final nameController = TextEditingController(text: data['name'] ?? '');
    final emailController = TextEditingController(text: data['email'] ?? '');
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Edit Admin Profile"),
        content: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Admin Name"),
                validator: (value) => value == null || value.trim().isEmpty
                    ? "Name cannot be empty"
                    : null,
              ),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
                validator: (value) => value == null || value.trim().isEmpty
                    ? "Email cannot be empty"
                    : null,
              ),
            ],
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
                      .collection('admins')
                      .doc(user.uid)
                      .update({
                        'name': nameController.text.trim(),
                        'email': emailController.text.trim(),
                      });
                }
                Navigator.of(ctx).pop();
                setState(() {});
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
      'admin_pics/${user.uid}.jpg',
    );

    await storageRef.putFile(file);
    final downloadUrl = await storageRef.getDownloadURL();

    await FirebaseFirestore.instance.collection('admins').doc(user.uid).update({
      'profilePic': downloadUrl,
    });

    setState(() {});
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Profile picture updated")));
  }

  Future<void> _deleteProfilePicture() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final storageRef = FirebaseStorage.instance.ref().child(
      'admin_pics/${user.uid}.jpg',
    );
    try {
      await storageRef.delete();
    } catch (_) {
      // ignore if file doesn't exist
    }

    await FirebaseFirestore.instance.collection('admins').doc(user.uid).update({
      'profilePic': FieldValue.delete(),
    });

    setState(() {});
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Profile picture removed")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Profile"),
        backgroundColor: Colors.deepPurple,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _fetchAdminData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No admin profile data found"));
          }

          final data = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.deepPurple,
                backgroundImage: data['profilePic'] != null
                    ? NetworkImage(data['profilePic'])
                    : null,
                child: data['profilePic'] == null
                    ? const Icon(
                        Icons.admin_panel_settings,
                        size: 40,
                        color: Colors.white,
                      )
                    : null,
              ),
              const SizedBox(height: 12),
              Text(
                data['name'] ?? "Admin Name",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Email: ${data['email'] ?? ''}",
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 24),

              Card(
                child: ListTile(
                  title: const Text("Total Users Managed"),
                  subtitle: Text("${data['usersCount']}"),
                ),
              ),
              Card(
                child: ListTile(
                  title: const Text("Programs Created"),
                  subtitle: Text("${data['programsCount']} Active"),
                ),
              ),
              Card(
                child: ListTile(
                  title: const Text("Certifications Issued"),
                  subtitle: Text("${data['certificationsCount']}"),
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
                child: const Text("Manage Settings"),
              ),
              TextButton(
                onPressed: () => _confirmLogout(context),
                child: const Text("Log Out"),
              ),
            ],
          );
        },
      ),
    );
  }
}
