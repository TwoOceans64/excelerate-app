import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

class ReviewApplicationsScreen extends StatelessWidget {
  final String programId;
  final String programTitle;

  const ReviewApplicationsScreen({
    super.key,
    required this.programId,
    required this.programTitle,
  });

  Future<void> _updateStatus(String appId, String status) async {
    await FirebaseFirestore.instance
        .collection('programs')
        .doc(programId)
        .collection('applications')
        .doc(appId)
        .update({'status': status});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Applications for $programTitle"),
        backgroundColor: Colors.deepPurple,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('programs')
            .doc(programId)
            .collection('applications')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Error loading applications"));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final apps = snapshot.data!.docs;
          if (apps.isEmpty) {
            return const Center(child: Text("No applications yet"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: apps.length,
            itemBuilder: (context, index) {
              final doc = apps[index];
              final data = doc.data() as Map<String, dynamic>;

              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(data['fullName'] ?? 'Unknown'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("ID: ${data['idNumber'] ?? 'N/A'}"),
                      Text("Phone: ${data['phoneNumber'] ?? 'N/A'}"),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        data['status'] ?? 'pending',
                        style: TextStyle(
                          color: (data['status'] == 'approved')
                              ? Colors.green
                              : (data['status'] == 'rejected')
                              ? Colors.red
                              : Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          minimumSize: const Size(70, 36),
                        ),
                        onPressed: () => _updateStatus(doc.id, 'approved'),
                        child: const Text("Approve"),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          minimumSize: const Size(70, 36),
                        ),
                        onPressed: () => _updateStatus(doc.id, 'rejected'),
                        child: const Text("Reject"),
                      ),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ApplicationDetailScreen(
                          applicationId: doc.id,
                          programId: programId,
                          data: data,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ApplicationDetailScreen extends StatelessWidget {
  final String applicationId;
  final String programId;
  final Map<String, dynamic> data;

  const ApplicationDetailScreen({
    super.key,
    required this.applicationId,
    required this.programId,
    required this.data,
  });

  Future<void> _updateStatus(BuildContext context, String status) async {
    await FirebaseFirestore.instance
        .collection('programs')
        .doc(programId)
        .collection('applications')
        .doc(applicationId)
        .update({'status': status});
    Navigator.pop(context); // go back after updating
  }

  Future<void> _openCV(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cvUrl = data['cvUrl']; // ✅ Firestore field for CV link

    return Scaffold(
      appBar: AppBar(
        title: const Text("Application Details"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              "Name: ${data['fullName'] ?? 'Unknown'}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("ID Number: ${data['idNumber'] ?? 'N/A'}"),
            Text("Phone: ${data['phoneNumber'] ?? 'N/A'}"),
            Text("Email: ${data['email'] ?? 'N/A'}"),
            Text("Education: ${data['education'] ?? 'N/A'}"),
            Text("Experience: ${data['experience'] ?? 'N/A'}"),
            Text("Skills: ${data['skills'] ?? 'N/A'}"),
            const SizedBox(height: 16),
            if (cvUrl != null && cvUrl.isNotEmpty)
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () => _openCV(cvUrl),
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text("View CV / Resume"),
              ),
            const SizedBox(height: 16),
            Text(
              "Status: ${data['status'] ?? 'pending'}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: () => _updateStatus(context, 'approved'),
                  child: const Text("Approve"),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () => _updateStatus(context, 'rejected'),
                  child: const Text("Reject"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
