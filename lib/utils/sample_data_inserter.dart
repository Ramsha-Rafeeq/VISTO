import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class SampleDataInserter extends StatelessWidget {
  const SampleDataInserter({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Insert Hyderabad Sample Data"),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: _insertSampleData,
          child: const Text("INSERT ALL PLACES"),
        ),
      ),
    );
  }

  Future<void> _insertSampleData() async {
    final db = FirebaseFirestore.instance;
    final cityRef = db.collection('cities').doc('hyderabad');

    final Map<String, Map<String, List<int>>> data = {
      // 🏰 Historical & Heritage
      'Charminar': _defaultPrices(),
      'Golconda Fort': _defaultPrices(),
      'Chowmahalla Palace': _defaultPrices(),
      'Qutb Shahi Tombs': _defaultPrices(),
      'Mecca Masjid': _defaultPrices(),
      'Paigah Tombs': _defaultPrices(),

      // 🕌 Religious
      'Birla Mandir': _defaultPrices(),
      'Jagannath Temple': _defaultPrices(),
      'Chilkur Balaji Temple': _defaultPrices(),
      'Sanghi Temple': _defaultPrices(),

      // 🖼 Museums & Culture
      'Salar Jung Museum': _defaultPrices(),
      'Nizam Museum': _defaultPrices(),

      // 🌳 Parks & Lakes
      'Hussain Sagar': _defaultPrices(),
      'Necklace Road': _defaultPrices(),
      'Lumbini Park': _defaultPrices(),
      'KBR National Park': _defaultPrices(),
      'Sanjeevaiah Park': _defaultPrices(),
      'Durgam Cheruvu': _defaultPrices(),

      // 🎬 Entertainment & Modern City
      'Ramoji Film City': _defaultPrices(),
      'Inorbit Mall': _defaultPrices(),
      'IKEA Hyderabad': _defaultPrices(),
      'Shilparamam': _defaultPrices(),
      'HITEC City': _defaultPrices(),

      // 🍽 Food & Local Vibe
      'Laad Bazaar': _defaultPrices(),
      'Tank Bund': _defaultPrices(),
      'Zoo': _defaultPrices(),
      'Wonderla': _defaultPrices(),
    };

    for (final place in data.keys) {
      await cityRef.collection('places').doc(place).set({
        'place_name': place,
        'prices': data[place],
      });
    }

    debugPrint("✅ ALL HYDERABAD PLACES INSERTED SUCCESSFULLY");
  }

  /// SAME 12 SERVICES × 5 RESPONSES
  Map<String, List<int>> _defaultPrices() {
    return {
      'Auto / Cab fares': [20, 25, 22, 18, 24],
      'Local transport': [10, 12, 15, 8, 9],
      'Food & street food': [30, 35, 25, 40, 32],
      'Beverages & snacks': [5, 7, 8, 6, 9],
      'Salon / Barber / Spa / Massage': [100, 120, 110, 90, 105],
      'Entry tickets for monuments & attractions': [50, 60, 55, 52, 58],
      'Shopping items & souvenirs': [200, 180, 220, 210, 190],
      'SIM cards / Recharge cards': [100, 150, 120, 130, 140],
      'Hotels': [800, 750, 900, 850, 780],
      'Adventure / entertainment activities': [300, 320, 310, 290, 305],
      'Miscellaneous services': [50, 60, 55, 65, 58],
      'Parking / toll / small travel extras': [10, 12, 15, 8, 9],
    };
  }
}
