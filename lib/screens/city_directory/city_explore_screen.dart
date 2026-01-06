import 'package:flutter/material.dart';
import '../place_query/place_query_screen.dart';

class CityExploreScreen extends StatelessWidget {
  final String cityName;
  const CityExploreScreen({super.key, required this.cityName});

  static final Map<String, List<String>> placeCategories = {
    '🏰 Historical & Heritage': [
      'Charminar',
      'Golconda Fort',
      'Chowmahalla Palace',
      'Qutb Shahi Tombs',
      'Mecca Masjid',
      'Paigah Tombs',
    ],
    '🕌 Religious Places': [
      'Birla Mandir',
      'Jagannath Temple',
      'Chilkur Balaji Temple',
      'Sanghi Temple',
    ],
    '🖼 Museums & Culture': ['Salar Jung Museum', 'Nizam Museum'],
    '🌳 Parks & Lakes': [
      'Hussain Sagar',
      'Necklace Road',
      'Lumbini Park',
      'KBR National Park',
      'Sanjeevaiah Park',
      'Durgam Cheruvu',
    ],
    '🎬 Entertainment & Modern City': [
      'Ramoji Film City',
      'Inorbit Mall',
      'IKEA Hyderabad',
      'Shilparamam',
      'HITEC City',
    ],
    '🍽 Food & Local Vibe': ['Laad Bazaar', 'Tank Bund', 'Zoo', 'Wonderla'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Explore $cityName'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      backgroundColor: Colors.grey.shade100,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: placeCategories.entries.map((category) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                category.key,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: category.value.map((place) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PlaceQueryScreen(placeName: place),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Text(
                        place,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
            ],
          );
        }).toList(),
      ),
    );
  }
}
