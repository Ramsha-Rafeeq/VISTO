import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  static final _db = FirebaseFirestore.instance;

  /// Query price of a specific item for a place
  static Future<String> queryPrice({
    required String place,
    required String query,
  }) async {
    try {
      // Search in the 'city_prices' collection where 'places' contain the place
      // For simplicity, we just search across all cities
      final snapshot = await _db
          .collectionGroup('places')
          .where('place_name', isEqualTo: place)
          .get();

      if (snapshot.docs.isEmpty) {
        return 'No data found for $place';
      }

      final doc = snapshot.docs.first;
      final Map<String, dynamic> prices = doc['prices'] ?? {};

      if (prices.containsKey(query)) {
        return '${query}: ${prices[query]}';
      } else {
        return 'No price found for "$query" in $place';
      }
    } catch (e) {
      return 'Error fetching price: $e';
    }
  }
}
