import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  Widget _buildMetricCard(String title, String value, Color color) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(value, style: TextStyle(fontSize: 20, color: color)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Home"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        color: Colors.white,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Metrics Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildMetricCard("Total Users", "1,250", Colors.deepPurple),
                _buildMetricCard("Active Programs", "28", Colors.orange),
                _buildMetricCard("Upcoming Sessions", "5", Colors.blue),
                _buildMetricCard("Certifications Issued", "312", Colors.green),
              ],
            ),

            const SizedBox(height: 24),
            const Text(
              "Upcoming Sessions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Card(
              child: ListTile(
                title: const Text("Team Meeting • 2:00 PM Today"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Rga Sciate Session • Internship Today"),
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              "Recommended Opportunities",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Card(
              child: ListTile(
                title: const Text("AI & Data Science Internship"),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                  ),
                  onPressed: () {},
                  child: const Text("Apply Now"),
                ),
              ),
            ),

            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),
              onPressed: () =>
                  Navigator.pushNamed(context, '/adminProgramListing'),
              child: const Text("Go to Program Listing"),
            ),

            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: () => Navigator.pushNamed(context, '/addProgram'),
              child: const Text("Add New Internship Program"),
            ),
          ],
        ),
      ),
    );
  }
}
