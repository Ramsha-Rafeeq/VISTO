// import 'package:cloud_firestore/cloud_firestore.dart';

// class StudentService {
//   static final _db = FirebaseFirestore.instance;

//   static Future<void> createStudent({
//     required String id,
//     required String name,
//     required String city,
//   }) async {
//     await _db.collection('students').doc(id).set({
//       'name': name,
//       'city': city,
//       'points': 0,
//       'streak': 0,
//       'contributions': 0,
//       'createdAt': FieldValue.serverTimestamp(),
//     });
//   }

//   static Stream<DocumentSnapshot> studentStream(String id) {
//     return _db.collection('students').doc(id).snapshots();
//   }

//   static Future<void> addContribution(String id) async {
//     await _db.collection('students').doc(id).update({
//       'contributions': FieldValue.increment(1),
//       'points': FieldValue.increment(10),
//     });
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';

/// 🧑‍🎓 STUDENT SERVICE
class StudentService {
  static final _db = FirebaseFirestore.instance;

  /// Create a new student
  static Future<void> createStudent({
    required String id,
    required String name,
    required String city,
  }) async {
    await _db.collection('students').doc(id).set({
      'name': name,
      'city': city,
      'points': 0,
      'streak': 0,
      'contributions': 0,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Stream for a specific student
  static Stream<DocumentSnapshot> studentStream(String id) {
    return _db.collection('students').doc(id).snapshots();
  }

  /// Add contribution and points for a student
  static Future<void> addContribution(String id) async {
    await _db.collection('students').doc(id).update({
      'contributions': FieldValue.increment(1),
      'points': FieldValue.increment(10),
    });
  }
}

/// 💰 CITY PRICE SERVICE
class FirestoreService {
  static final _db = FirebaseFirestore.instance;

  /// Query the price of an item in a specific place
  static Future<String> queryPrice({
    required String place,
    required String query,
  }) async {
    try {
      final placeRef = _db.collection('cities').doc(place).collection('prices');

      final snapshot = await placeRef
          .where('item', isEqualTo: query)
          .limit(1)
          .get();

      if (snapshot.docs.isNotEmpty) {
        final data = snapshot.docs.first.data();
        return 'Price of ${data['item']}: ₹${data['price']}';
      } else {
        return 'No price info found for "$query" in $place.';
      }
    } catch (e) {
      return 'Error fetching price: $e';
    }
  }

  /// Get all prices for a specific place
  static Future<List<Map<String, dynamic>>> getAllPrices(String place) async {
    try {
      final snapshot = await _db
          .collection('cities')
          .doc(place)
          .collection('prices')
          .get();

      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      return [];
    }
  }
}
