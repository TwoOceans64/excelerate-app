import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../theme/app_theme.dart';

class LearnerHomeScreen extends StatelessWidget {
  const LearnerHomeScreen({super.key});

  Widget _buildMeetingCard(String title, String time) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.calendar_today, color: Colors.deepPurple),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(time),
      ),
    );
  }

  Widget _buildInternshipCard(String title, double progress) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              color: Colors.deepPurple,
              minHeight: 8,
            ),
            const SizedBox(height: 8),
            Text("${(progress * 100).toInt()}% completed"),
          ],
        ),
      ),
    );
  }

  Widget _buildAnnouncementCard(String title, String message) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.campaign, color: Colors.orange),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Learner Home"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.excelerateGradient),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text(
              "Welcome back, Learner!",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),

            // Upcoming Meetings Section
            const Text(
              "Upcoming Meetings",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('meetings')
                  .where('userId', isEqualTo: userId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final meetings = snapshot.data!.docs;
                if (meetings.isEmpty) {
                  return const Text(
                    "No upcoming meetings",
                    style: TextStyle(color: Colors.white),
                  );
                }
                return Column(
                  children: meetings.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return _buildMeetingCard(data['title'], data['time']);
                  }).toList(),
                );
              },
            ),

            const SizedBox(height: 24),

            // Active Internships Section
            const Text(
              "Active Internships",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('internships')
                  .where('userId', isEqualTo: userId)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final internships = snapshot.data!.docs;
                if (internships.isEmpty) {
                  return const Text(
                    "No active internships",
                    style: TextStyle(color: Colors.white),
                  );
                }
                return Column(
                  children: internships.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return _buildInternshipCard(
                      data['title'],
                      (data['progress'] ?? 0.0).toDouble(),
                    );
                  }).toList(),
                );
              },
            ),

            const SizedBox(height: 24),

            // Announcements Section
            const Text(
              "Announcements",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('announcements')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final announcements = snapshot.data!.docs;
                if (announcements.isEmpty) {
                  return const Text(
                    "No announcements",
                    style: TextStyle(color: Colors.white),
                  );
                }
                return Column(
                  children: announcements.map((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    return _buildAnnouncementCard(
                      data['title'],
                      data['message'],
                    );
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
