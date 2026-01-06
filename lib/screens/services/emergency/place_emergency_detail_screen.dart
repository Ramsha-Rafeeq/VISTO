import 'package:flutter/material.dart';

class PlaceEmergencyDetailScreen extends StatelessWidget {
  final String placeName;

  const PlaceEmergencyDetailScreen({super.key, required this.placeName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(placeName),
        backgroundColor: Colors.red.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _infoCard(
              icon: Icons.local_police,
              title: 'Nearest Police Station',
              subtitle: '$placeName Police Station',
              phone: '112',
            ),
            const SizedBox(height: 16),
            _infoCard(
              icon: Icons.local_hospital,
              title: 'Nearest Hospital',
              subtitle: 'Government Hospital',
              phone: '108',
            ),
            const SizedBox(height: 24),
            const Text(
              '⚠️ If it is a life-threatening emergency, dial 112 immediately.',
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required String phone,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 32, color: Colors.red),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(subtitle),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.call, color: Colors.green),
            onPressed: () {
              // later: launchUrl(tel:)
            },
          ),
        ],
      ),
    );
  }
}
