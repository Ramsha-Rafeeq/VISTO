// import 'package:flutter/material.dart';

// class BadgeCollectionScreen extends StatelessWidget {
//   const BadgeCollectionScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final badges = [
//       'First Submit',
//       '10 Submissions',
//       '50 Submissions',
//       'Top Contributor',
//       '7 Day Streak',
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2E7D32),
//         title: const Text('Badges'),
//       ),
//       body: GridView.count(
//         padding: const EdgeInsets.all(16),
//         crossAxisCount: 3,
//         children: badges
//             .map(
//               (b) => Column(
//                 children: [
//                   CircleAvatar(
//                     radius: 30,
//                     backgroundColor: Colors.green[100],
//                     child: const Icon(Icons.emoji_events),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(b, textAlign: TextAlign.center),
//                 ],
//               ),
//             )
//             .toList(),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BadgeCollectionScreen extends StatefulWidget {
  const BadgeCollectionScreen({super.key});

  @override
  State<BadgeCollectionScreen> createState() => _BadgeCollectionScreenState();
}

class _BadgeCollectionScreenState extends State<BadgeCollectionScreen> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  List<String> earnedBadges = [];
  String studentPhone = '';

  // All possible badges
  final allBadges = [
    'First Submit',
    '10 Submissions',
    '50 Submissions',
    'Top Contributor',
    '7 Day Streak',
  ];

  @override
  void initState() {
    super.initState();
    _loadBadges();
  }

  Future<void> _loadBadges() async {
    final prefs = await SharedPreferences.getInstance();
    studentPhone = prefs.getString('phone') ?? '';

    if (studentPhone.isEmpty) return;

    // Fetch student document from Firestore
    final doc = await _db.collection('students').doc(studentPhone).get();

    if (doc.exists) {
      final int submissions = doc['contributions'] ?? 0;
      final int streak = doc['streak'] ?? 0;
      final bool topContributor = doc['topContributor'] ?? false;

      List<String> temp = [];

      if (submissions >= 1) temp.add('First Submit');
      if (submissions >= 10) temp.add('10 Submissions');
      if (submissions >= 50) temp.add('50 Submissions');
      if (streak >= 7) temp.add('7 Day Streak');
      if (topContributor) temp.add('Top Contributor');

      setState(() {
        earnedBadges = temp;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('Badges'),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 3,
        children: allBadges.map((b) {
          final bool unlocked = earnedBadges.contains(b);
          return Column(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: unlocked
                    ? Colors.green[100]
                    : Colors.grey[300],
                child: Icon(
                  Icons.emoji_events,
                  color: unlocked ? Colors.green[700] : Colors.grey[500],
                ),
              ),
              const SizedBox(height: 6),
              Text(
                b,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: unlocked ? Colors.black : Colors.black38,
                  fontWeight: unlocked ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
