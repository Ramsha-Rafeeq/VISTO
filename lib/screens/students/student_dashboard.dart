// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'submit_price_screen.dart';
// import 'rewards_screen.dart';
// import 'badge_collection_screen.dart';

// class StudentDashboard extends StatefulWidget {
//   const StudentDashboard({super.key});

//   @override
//   State<StudentDashboard> createState() => _StudentDashboardState();
// }

// class _StudentDashboardState extends State<StudentDashboard> {
//   String name = '';
//   String city = '';

//   int points = 0;
//   int streak = 0;
//   int contributions = 0;

//   @override
//   void initState() {
//     super.initState();
//     _loadData();
//   }

//   Future<void> _loadData() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       name = prefs.getString('name') ?? 'Student';
//       city = prefs.getString('city') ?? 'Hyderabad';
//       points = prefs.getInt('points') ?? 0;
//       streak = prefs.getInt('streak') ?? 0;
//       contributions = prefs.getInt('contributions') ?? 0;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2E7D32),
//         title: const Text('Student Dashboard'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.emoji_events),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => const BadgeCollectionScreen(),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             /// LEFT SIDE
//             Expanded(
//               flex: 2,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Hi, $name 👋',
//                     style: const TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF2E7D32),
//                     ),
//                   ),
//                   Text(city, style: const TextStyle(color: Colors.black54)),
//                   const SizedBox(height: 20),

//                   /// STATS
//                   Row(
//                     children: [
//                       _statBox('Points', points),
//                       _statBox('Streak', streak),
//                       _statBox('Submits', contributions),
//                     ],
//                   ),
//                   const SizedBox(height: 24),

//                   /// MAIN ACTIONS
//                   Row(
//                     children: [
//                       _bigAction(
//                         'Submit Prices',
//                         Icons.receipt_long,
//                         Colors.green,
//                         () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => const SubmitPriceScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                       const SizedBox(width: 16),
//                       _bigAction(
//                         'Rewards',
//                         Icons.card_giftcard,
//                         Colors.purple,
//                         () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => const RewardsScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 24),

//                   /// WEEKLY CHALLENGE
//                   _challengeCard(),
//                 ],
//               ),
//             ),

//             const SizedBox(width: 16),

//             /// RIGHT SIDE LEADERBOARD
//             Expanded(flex: 1, child: _leaderboard()),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _statBox(String title, int value) {
//     return Expanded(
//       child: Container(
//         margin: const EdgeInsets.only(right: 8),
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(14),
//         ),
//         child: Column(
//           children: [
//             TweenAnimationBuilder<int>(
//               tween: IntTween(begin: 0, end: value),
//               duration: const Duration(milliseconds: 600),
//               builder: (_, v, __) => Text(
//                 '$v',
//                 style: const TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(title, style: const TextStyle(color: Colors.black54)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _bigAction(
//     String title,
//     IconData icon,
//     Color color,
//     VoidCallback onTap,
//   ) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           height: 140,
//           decoration: BoxDecoration(
//             color: color,
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, size: 40, color: Colors.white),
//               const SizedBox(height: 12),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _challengeCard() {
//     double progress = contributions >= 10 ? 1.0 : contributions / 10.0;

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.green[50],
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Weekly Challenge',
//             style: TextStyle(fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 6),
//           const Text('Submit 10 prices this week'),
//           const SizedBox(height: 10),
//           LinearProgressIndicator(value: progress),
//         ],
//       ),
//     );
//   }

//   Widget _leaderboard() {
//     final List<Map<String, Object>> leaders = [
//       {'name': 'Ayaan', 'points': 520},
//       {'name': 'Sara', 'points': 430},
//       {'name': name, 'points': points},
//     ];

//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Leaderboard',
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//           ),
//           const SizedBox(height: 12),

//           ...leaders.asMap().entries.map((e) {
//             final String displayName =
//                 (e.value['name'] as String?) ?? 'Unknown';
//             final int displayPoints = (e.value['points'] as int?) ?? 0;

//             return Padding(
//               padding: const EdgeInsets.only(bottom: 10),
//               child: Row(
//                 children: [
//                   Text('#${e.key + 1}'),
//                   const SizedBox(width: 8),

//                   CircleAvatar(
//                     radius: 14,
//                     backgroundColor: Colors.green,
//                     child: Text(
//                       displayName[0],
//                       style: const TextStyle(color: Colors.white),
//                     ),
//                   ),

//                   const SizedBox(width: 8),

//                   Expanded(
//                     child: Text(displayName, overflow: TextOverflow.ellipsis),
//                   ),

//                   Text('$displayPoints pts'),
//                 ],
//               ),
//             );
//           }).toList(),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // <-- Firestore
import 'submit_price_screen.dart';
import 'rewards_screen.dart';
import 'badge_collection_screen.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  String name = '';
  String city = '';
  String phone = '';

  int points = 0;
  int streak = 0;
  int contributions = 0;

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name') ?? 'Student';
      city = prefs.getString('city') ?? 'Hyderabad';
      phone = prefs.getString('phone') ?? '';
    });

    if (phone.isNotEmpty) {
      _listenStudentData(phone);
    }
  }

  void _listenStudentData(String phone) {
    _db.collection('students').doc(phone).snapshots().listen((snapshot) {
      if (snapshot.exists) {
        final data = snapshot.data()!;
        setState(() {
          points = (data['points'] as int?) ?? 0;
          streak = (data['streak'] as int?) ?? 0;
          contributions = (data['contributions'] as int?) ?? 0;
        });

        // Update SharedPreferences
        _updatePrefs(
          points: points,
          streak: streak,
          contributions: contributions,
        );
      }
    });
  }

  Future<void> _updatePrefs({
    required int points,
    required int streak,
    required int contributions,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('points', points);
    await prefs.setInt('streak', streak);
    await prefs.setInt('contributions', contributions);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.emoji_events),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BadgeCollectionScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            /// LEFT SIDE
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hi, $name 👋',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                  Text(city, style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 20),

                  /// STATS
                  Row(
                    children: [
                      _statBox('Points', points),
                      _statBox('Streak', streak),
                      _statBox('Submits', contributions),
                    ],
                  ),
                  const SizedBox(height: 24),

                  /// MAIN ACTIONS
                  Row(
                    children: [
                      _bigAction(
                        'Submit Prices',
                        Icons.receipt_long,
                        Colors.green,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubmitPriceScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 16),
                      _bigAction(
                        'Rewards',
                        Icons.card_giftcard,
                        Colors.purple,
                        () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RewardsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  /// WEEKLY CHALLENGE
                  _challengeCard(),
                ],
              ),
            ),

            const SizedBox(width: 16),

            /// RIGHT SIDE LEADERBOARD
            Expanded(flex: 1, child: _leaderboard()),
          ],
        ),
      ),
    );
  }

  Widget _statBox(String title, int value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: value),
              duration: const Duration(milliseconds: 600),
              builder: (_, v, __) => Text(
                '$v',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  Widget _bigAction(
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 140,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _challengeCard() {
    double progress = contributions >= 10 ? 1.0 : contributions / 10.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Weekly Challenge',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text('Submit 10 prices this week'),
          const SizedBox(height: 10),
          LinearProgressIndicator(value: progress),
        ],
      ),
    );
  }

  Widget _leaderboard() {
    final List<Map<String, Object>> leaders = [
      {'name': 'Ayaan', 'points': 520},
      {'name': 'Sara', 'points': 430},
      {'name': name, 'points': points},
    ];

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Leaderboard',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 12),

          ...leaders.asMap().entries.map((e) {
            final String displayName =
                (e.value['name'] as String?) ?? 'Unknown';
            final int displayPoints = (e.value['points'] as int?) ?? 0;

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Text('#${e.key + 1}'),
                  const SizedBox(width: 8),

                  CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.green,
                    child: Text(
                      displayName[0],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(displayName, overflow: TextOverflow.ellipsis),
                  ),

                  Text('$displayPoints pts'),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
