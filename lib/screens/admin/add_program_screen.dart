import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddProgramScreen extends StatefulWidget {
  const AddProgramScreen({super.key});

  @override
  State<AddProgramScreen> createState() => _AddProgramScreenState();
}

class _AddProgramScreenState extends State<AddProgramScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _skillsController = TextEditingController();

  bool _loading = false;

  Future<void> _addProgram() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      await FirebaseFirestore.instance.collection('programs').add({
        'title': _titleController.text.trim(),
        'description': _descriptionController.text.trim(),
        'duration': _durationController.text.trim(),
        'level': _levelController.text.trim(),
        'skills': _skillsController.text.trim().split(','), // comma-separated
        'createdAt': FieldValue.serverTimestamp(),
        'createdBy': 'adminUID', // replace with actual admin UID
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Program added successfully")),
      );

      Navigator.pop(context); // go back after adding
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Internship Program")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(labelText: "Title"),
                  validator: (value) =>
                      value!.isEmpty ? "Enter program title" : null,
                ),
                TextFormField(
                  controller: _descriptionController,
                  decoration: const InputDecoration(labelText: "Description"),
                  validator: (value) =>
                      value!.isEmpty ? "Enter description" : null,
                ),
                TextFormField(
                  controller: _durationController,
                  decoration: const InputDecoration(labelText: "Duration"),
                  validator: (value) =>
                      value!.isEmpty ? "Enter duration" : null,
                ),
                TextFormField(
                  controller: _levelController,
                  decoration: const InputDecoration(labelText: "Level"),
                  validator: (value) => value!.isEmpty ? "Enter level" : null,
                ),
                TextFormField(
                  controller: _skillsController,
                  decoration: const InputDecoration(
                    labelText: "Skills (comma separated)",
                  ),
                  validator: (value) => value!.isEmpty ? "Enter skills" : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _loading ? null : _addProgram,
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Add Program"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
