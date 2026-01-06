import 'package:flutter/material.dart';
import 'feedback/feedback_form.dart';
import 'issues/issue_form.dart';

class ServicesScreen extends StatelessWidget {
  final String userId;

  const ServicesScreen({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Visto Services'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _serviceCard(
              context,
              title: "📝 Feedback",
              subtitle: "Give your feedback quickly",
              color: Colors.green,
              icon: Icons.feedback,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FeedbackForm(userId: userId)),
              ),
            ),
            const SizedBox(height: 16),
            _serviceCard(
              context,
              title: "❗ Report an Issue",
              subtitle: "Travel safety report",
              color: Colors.red,
              icon: Icons.report_problem,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => IssueForm(userId: userId)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.8), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 40),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
