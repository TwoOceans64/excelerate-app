import 'dart:io'; // ✅ Needed for File class
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart'; // ✅ For preview

class ApplyFormScreen extends StatefulWidget {
  final String programId; // program document ID

  const ApplyFormScreen({super.key, required this.programId});

  @override
  State<ApplyFormScreen> createState() => _ApplyFormScreenState();
}

class _ApplyFormScreenState extends State<ApplyFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _idNumberController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String? _cvUrl;
  String? _cvFileName; // ✅ Track uploaded file name
  bool _loading = false;
  double _uploadProgress = 0.0; // ✅ Track upload progress
  UploadTask? _currentUploadTask; // ✅ Track current upload task

  // ✅ Max file size = 5 MB
  static const int maxFileSizeBytes = 5 * 1024 * 1024;

  Future<void> _uploadCV() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'], // ✅ Only allow PDF
    );

    if (result != null && result.files.single.path != null) {
      final filePath = result.files.single.path!;
      final fileName = result.files.single.name;
      final fileSize = result.files.single.size;

      // ✅ Check file size
      if (fileSize > maxFileSizeBytes) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("File too large. Max size is 5 MB")),
        );
        return;
      }

      // ✅ Check for duplicate upload
      if (_cvFileName != null && _cvFileName == fileName) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You already uploaded this file")),
        );
        return;
      }

      // Store CVs under program-specific folder
      final ref = FirebaseStorage.instance.ref().child(
        'programs/${widget.programId}/applications/${_idNumberController.text.trim()}_$fileName',
      );

      final uploadTask = ref.putFile(File(filePath));
      _currentUploadTask = uploadTask;

      // ✅ Listen to progress
      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        setState(() {
          _uploadProgress = snapshot.bytesTransferred / snapshot.totalBytes;
        });
      });

      try {
        await uploadTask;
        final downloadUrl = await ref.getDownloadURL();

        setState(() {
          _cvUrl = downloadUrl;
          _cvFileName = fileName; // ✅ Save file name
          _uploadProgress = 0.0; // reset after completion
          _currentUploadTask = null;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("CV uploaded successfully")),
        );
      } catch (e) {
        if (e is FirebaseException && e.code == 'canceled') {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Upload canceled")));
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Error: $e")));
        }
        setState(() {
          _uploadProgress = 0.0;
          _currentUploadTask = null;
        });
      }
    }
  }

  void _cancelUpload() {
    _currentUploadTask?.cancel();
    setState(() {
      _uploadProgress = 0.0;
      _currentUploadTask = null;
      _cvFileName = null;
    });
  }

  Future<void> _previewCV() async {
    if (_cvUrl == null) return;
    final uri = Uri.parse(_cvUrl!);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not open CV preview")),
      );
    }
  }

  void _deleteCV() {
    setState(() {
      _cvUrl = null;
      _cvFileName = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("CV removed. Please upload again.")),
    );
  }

  Future<void> _submitApplication() async {
    if (!_formKey.currentState!.validate() || _cvUrl == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please complete all fields and upload CV"),
        ),
      );
      return;
    }

    setState(() => _loading = true);

    try {
      await FirebaseFirestore.instance
          .collection('programs')
          .doc(widget.programId)
          .collection('applications')
          .add({
            'fullName': _fullNameController.text.trim(),
            'idNumber': _idNumberController.text.trim(),
            'phoneNumber': _phoneController.text.trim(),
            'cvUrl': _cvUrl, // ✅ Save CV download URL
            'status': 'pending',
            'appliedAt': FieldValue.serverTimestamp(),
          });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Application submitted successfully")),
      );

      Navigator.pop(context);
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
      appBar: AppBar(title: const Text("Apply for Internship")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: _fullNameController,
                  decoration: const InputDecoration(labelText: "Full Name"),
                  validator: (value) =>
                      value!.isEmpty ? "Enter your full name" : null,
                ),
                TextFormField(
                  controller: _idNumberController,
                  decoration: const InputDecoration(labelText: "ID Number"),
                  validator: (value) =>
                      value!.isEmpty ? "Enter your ID number" : null,
                ),
                TextFormField(
                  controller: _phoneController,
                  decoration: const InputDecoration(labelText: "Phone Number"),
                  validator: (value) =>
                      value!.isEmpty ? "Enter your phone number" : null,
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: _uploadCV,
                  icon: const Icon(Icons.upload_file),
                  label: const Text("Upload CV (PDF only)"),
                ),
                if (_uploadProgress > 0 && _uploadProgress < 1) ...[
                  const SizedBox(height: 10),
                  LinearProgressIndicator(value: _uploadProgress),
                  Text(
                    "${(_uploadProgress * 100).toStringAsFixed(0)}% uploaded",
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: _cancelUpload,
                    icon: const Icon(Icons.cancel),
                    label: const Text("Cancel Upload"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                    ),
                  ),
                ],
                if (_cvUrl != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    "CV uploaded ✔",
                    style: const TextStyle(color: Colors.green),
                  ),
                  if (_cvFileName != null) ...[
                    const SizedBox(height: 5),
                    Text(
                      "File: $_cvFileName",
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: _previewCV,
                        icon: const Icon(Icons.picture_as_pdf),
                        label: const Text("Preview CV"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: _deleteCV,
                        icon: const Icon(Icons.delete),
                        label: const Text("Delete CV"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _loading ? null : _submitApplication,
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text("Submit Application"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
