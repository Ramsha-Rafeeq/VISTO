// import 'package:flutter/material.dart';

// class RewardsScreen extends StatefulWidget {
//   const RewardsScreen({super.key});

//   @override
//   State<RewardsScreen> createState() => _RewardsScreenState();
// }

// class _RewardsScreenState extends State<RewardsScreen>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _badgeController;
//   late Animation<double> _scaleAnim;

//   // ACTUAL demo values
//   int totalSubmissions = 0; // Start with 0
//   String userCity = "Hyderabad";
//   String currentTopCity = "Hyderabad";

//   final rewards = [
//     {
//       'title': 'Zomato Voucher',
//       'subtitle': '₹100 food voucher',
//       'required': 50,
//       'icon': Icons.fastfood,
//       'color': Colors.orange,
//     },
//     {
//       'title': 'Amazon Voucher',
//       'subtitle': '10% off shopping',
//       'required': 100,
//       'icon': Icons.shopping_cart,
//       'color': Colors.blue,
//     },
//     {
//       'title': 'Travel Cashback',
//       'subtitle': '₹250 cashback',
//       'required': 200,
//       'icon': Icons.card_travel,
//       'color': Colors.green,
//     },
//   ];

//   // EMPTY contribution history if user hasn't submitted anything
//   final List<Map<String, dynamic>> contributions = [];

//   @override
//   void initState() {
//     super.initState();
//     _badgeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );
//     _scaleAnim = CurvedAnimation(
//       parent: _badgeController,
//       curve: Curves.easeOutBack,
//     );

//     _badgeController.forward();
//   }

//   @override
//   void dispose() {
//     _badgeController.dispose();
//     super.dispose();
//   }

//   bool isTopContributorCity() {
//     // Dynamic city top contributor logic
//     return totalSubmissions > 0 && userCity == currentTopCity;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2E7D32),
//         title: const Text('Rewards & Badges'),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// HEADER
//             const Text(
//               'Your Rewards Progress',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               'Total submissions: $totalSubmissions',
//               style: const TextStyle(color: Colors.black54),
//             ),

//             const SizedBox(height: 20),

//             /// REWARD CARDS
//             ...rewards.map((r) => _rewardCard(r)),

//             const SizedBox(height: 30),

//             /// BADGES
//             const Text(
//               'Badges Earned',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),

//             ScaleTransition(
//               scale: _scaleAnim,
//               child: Wrap(
//                 spacing: 14,
//                 runSpacing: 14,
//                 children: [
//                   _badge('Starter', Icons.star_border, true),
//                   _badge(
//                     'Contributor',
//                     Icons.trending_up,
//                     totalSubmissions >= 10,
//                   ),
//                   _badge(
//                     'City Hero',
//                     Icons.location_city,
//                     isTopContributorCity(),
//                   ),
//                   _badge(
//                     'Top Analyst',
//                     Icons.analytics,
//                     totalSubmissions >= 100,
//                   ),
//                 ],
//               ),
//             ),

//             const SizedBox(height: 30),

//             /// CONTRIBUTION HISTORY (only if submissions exist)
//             if (totalSubmissions > 0) ...[
//               const Text(
//                 'Contribution History',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               ...contributions.map((c) => _contributionTile(c)),
//             ],

//             const SizedBox(height: 30),

//             /// STATIC REWARD REDEMPTION (direct in account)
//             const Text(
//               'Redeem Rewards',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),
//             ...rewards.map(
//               (r) => Container(
//                 margin: const EdgeInsets.only(bottom: 12),
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: r['color'] as Color,
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(
//                         content: Text(
//                           'Redeemed ${r['title']} directly to account',
//                         ),
//                       ),
//                     );
//                   },
//                   child: Text(
//                     'Redeem ${r['title']}',
//                     style: const TextStyle(fontSize: 16),
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ================= REWARD CARD =================
//   Widget _rewardCard(Map<String, dynamic> r) {
//     final int required = r['required'] as int;
//     final double progress = totalSubmissions > 0
//         ? (totalSubmissions / required).clamp(0.0, 1.0)
//         : 0.0;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               CircleAvatar(
//                 backgroundColor: (r['color'] as Color).withOpacity(0.15),
//                 child: Icon(r['icon'] as IconData, color: r['color'] as Color),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       r['title'] as String,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       r['subtitle'] as String,
//                       style: const TextStyle(color: Colors.black54),
//                     ),
//                   ],
//                 ),
//               ),
//               Text(
//                 '${required} submits',
//                 style: const TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),

//           const SizedBox(height: 14),

//           /// PROGRESS BAR (Animated)
//           TweenAnimationBuilder<double>(
//             tween: Tween(begin: 0, end: progress),
//             duration: const Duration(milliseconds: 800),
//             builder: (_, value, __) => LinearProgressIndicator(
//               value: value,
//               backgroundColor: Colors.grey[200],
//               color: r['color'] as Color,
//               minHeight: 8,
//             ),
//           ),

//           const SizedBox(height: 8),

//           Text(
//             '${(progress * 100).toInt()}% completed',
//             style: const TextStyle(fontSize: 12, color: Colors.black54),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ================= BADGE =================
//   Widget _badge(String title, IconData icon, bool unlocked) {
//     return Container(
//       width: 100,
//       padding: const EdgeInsets.symmetric(vertical: 14),
//       decoration: BoxDecoration(
//         color: unlocked ? Colors.green[50] : Colors.grey[200],
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: unlocked ? Colors.green : Colors.grey,
//           width: 1,
//         ),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, size: 30, color: unlocked ? Colors.green : Colors.grey),
//           const SizedBox(height: 8),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.w600,
//               color: unlocked ? Colors.black : Colors.black38,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ================= CONTRIBUTION TILE =================
//   Widget _contributionTile(Map<String, dynamic> c) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 6,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 c['date'],
//                 style: const TextStyle(fontSize: 12, color: Colors.black54),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 c['item'],
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 c['category'],
//                 style: const TextStyle(fontSize: 12, color: Colors.black45),
//               ),
//             ],
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Text(
//                 '₹${c['price']}',
//                 style: const TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Text(
//                 c['city'],
//                 style: const TextStyle(fontSize: 12, color: Colors.black45),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _badgeController;
  late Animation<double> _scaleAnim;

  String studentPhone = '';
  int totalSubmissions = 0;
  String userCity = "Hyderabad";
  String currentTopCity = "Hyderabad";
  List<Map<String, dynamic>> contributions = [];

  final rewards = [
    {
      'title': 'Zomato Voucher',
      'subtitle': '₹100 food voucher',
      'required': 50,
      'icon': Icons.fastfood,
      'color': Colors.orange,
    },
    {
      'title': 'Amazon Voucher',
      'subtitle': '10% off shopping',
      'required': 100,
      'icon': Icons.shopping_cart,
      'color': Colors.blue,
    },
    {
      'title': 'Travel Cashback',
      'subtitle': '₹250 cashback',
      'required': 200,
      'icon': Icons.card_travel,
      'color': Colors.green,
    },
  ];

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _badgeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scaleAnim = CurvedAnimation(
      parent: _badgeController,
      curve: Curves.easeOutBack,
    );

    _badgeController.forward();
    _loadStudentData();
  }

  Future<void> _loadStudentData() async {
    final prefs = await SharedPreferences.getInstance();
    studentPhone = prefs.getString('phone') ?? '';

    if (studentPhone.isEmpty) return;

    // Load student info from Firestore
    final doc = await _db.collection('students').doc(studentPhone).get();
    if (doc.exists) {
      setState(() {
        totalSubmissions = doc['contributions'] ?? 0;
        userCity = doc['city'] ?? 'Hyderabad';
      });
    }

    // Load contribution history
    final snapshot = await _db
        .collection('submissions')
        .where('studentPhone', isEqualTo: studentPhone)
        .orderBy('submittedAt', descending: true)
        .get();

    final List<Map<String, dynamic>> temp = [];
    for (var doc in snapshot.docs) {
      temp.add({
        'date': (doc['submittedAt'] as Timestamp).toDate().toString().split(
          ' ',
        )[0],
        'item': doc['item'] ?? doc['service'] ?? '-',
        'category': doc['category'] ?? '-',
        'price': doc['price'] ?? '-',
        'city': doc['area'] ?? userCity,
      });
    }

    setState(() {
      contributions = temp;
    });

    // Determine top city dynamically (highest submissions city)
    final citySnapshot = await _db
        .collection('students')
        .orderBy('contributions', descending: true)
        .limit(1)
        .get();
    if (citySnapshot.docs.isNotEmpty) {
      currentTopCity = citySnapshot.docs.first['city'] ?? 'Hyderabad';
    }
  }

  @override
  void dispose() {
    _badgeController.dispose();
    super.dispose();
  }

  bool isTopContributorCity() {
    return totalSubmissions > 0 && userCity == currentTopCity;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('Rewards & Badges'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER
            const Text(
              'Your Rewards Progress',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'Total submissions: $totalSubmissions',
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),

            /// REWARD CARDS
            ...rewards.map((r) => _rewardCard(r)),

            const SizedBox(height: 30),

            /// BADGES
            const Text(
              'Badges Earned',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ScaleTransition(
              scale: _scaleAnim,
              child: Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  _badge('Starter', Icons.star_border, true),
                  _badge(
                    'Contributor',
                    Icons.trending_up,
                    totalSubmissions >= 10,
                  ),
                  _badge(
                    'City Hero',
                    Icons.location_city,
                    isTopContributorCity(),
                  ),
                  _badge(
                    'Top Analyst',
                    Icons.analytics,
                    totalSubmissions >= 100,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// CONTRIBUTION HISTORY
            if (totalSubmissions > 0) ...[
              const Text(
                'Contribution History',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...contributions.map((c) => _contributionTile(c)),
            ],

            const SizedBox(height: 30),

            /// STATIC REWARD REDEMPTION
            const Text(
              'Redeem Rewards',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...rewards.map(
              (r) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: r['color'] as Color,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Redeemed ${r['title']} directly to account',
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'Redeem ${r['title']}',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= REWARD CARD =================
  Widget _rewardCard(Map<String, dynamic> r) {
    final int required = r['required'] as int;
    final double progress = totalSubmissions > 0
        ? (totalSubmissions / required).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: (r['color'] as Color).withOpacity(0.15),
                child: Icon(r['icon'] as IconData, color: r['color'] as Color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r['title'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      r['subtitle'] as String,
                      style: const TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ),
              Text(
                '${required} submits',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: const Duration(milliseconds: 800),
            builder: (_, value, __) => LinearProgressIndicator(
              value: value,
              backgroundColor: Colors.grey[200],
              color: r['color'] as Color,
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${(progress * 100).toInt()}% completed',
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  /// ================= BADGE =================
  Widget _badge(String title, IconData icon, bool unlocked) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: unlocked ? Colors.green[50] : Colors.grey[200],
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: unlocked ? Colors.green : Colors.grey,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: unlocked ? Colors.green : Colors.grey),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: unlocked ? Colors.black : Colors.black38,
            ),
          ),
        ],
      ),
    );
  }

  /// ================= CONTRIBUTION TILE =================
  Widget _contributionTile(Map<String, dynamic> c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                c['date'],
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const SizedBox(height: 2),
              Text(
                c['item'],
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                c['category'],
                style: const TextStyle(fontSize: 12, color: Colors.black45),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '₹${c['price']}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                c['city'],
                style: const TextStyle(fontSize: 12, color: Colors.black45),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
