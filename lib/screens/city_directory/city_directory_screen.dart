import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CityPriceDirectoryScreen extends StatelessWidget {
  final String cityName;

  const CityPriceDirectoryScreen({super.key, required this.cityName});

  @override
  Widget build(BuildContext context) {
    // Reference to Firestore collection
    final CollectionReference pricesCollection = FirebaseFirestore.instance
        .collection('city_prices');

    return Scaffold(
      appBar: AppBar(
        title: Text('$cityName Price Directory'),
        backgroundColor: const Color(0xFF2E7D32),
        elevation: 0,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: pricesCollection
            .doc(cityName.toLowerCase()) // document for each city
            .collection('places')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF2E7D32)),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'No price data available for this city.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          final List<QueryDocumentSnapshot> documents = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: documents.length,
            itemBuilder: (context, index) {
              final doc = documents[index];
              final String placeName = doc['place_name'] ?? 'Unknown';
              final Map<String, dynamic> prices = doc['prices'] ?? {};

              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ExpansionTile(
                  backgroundColor: Colors.white,
                  collapsedBackgroundColor: Colors.white,
                  leading: const Icon(
                    Icons.location_city,
                    color: Color(0xFF2E7D32),
                  ),
                  title: Text(
                    placeName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  children: prices.entries.map((entry) {
                    return ListTile(
                      leading: const Icon(
                        Icons.attach_money,
                        color: Color(0xFF2E7D32),
                      ),
                      title: Text(entry.key),
                      trailing: Text(
                        entry.value.toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
