import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'place_emergency_detail_screen.dart';

class EmergencyHelpScreen extends StatefulWidget {
  final String userId; // pass logged-in user id

  const EmergencyHelpScreen({super.key, required this.userId});

  @override
  State<EmergencyHelpScreen> createState() => _EmergencyHelpScreenState();
}

class _EmergencyHelpScreenState extends State<EmergencyHelpScreen> {
  static final Map<String, List<String>> categories = {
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
    '🍽 Food & Local Vibe': ['Laad Bazaar', 'Tank Bund'],
  };

  final Set<String> bookmarked = {};
  final _db = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final snapshot = await _db
        .collection('users')
        .doc(widget.userId)
        .collection('bookmarks')
        .get();

    setState(() {
      bookmarked.addAll(snapshot.docs.map((doc) => doc.id));
    });
  }

  Future<void> _toggleBookmark(String place) async {
    final ref = _db
        .collection('users')
        .doc(widget.userId)
        .collection('bookmarks')
        .doc(place);

    if (bookmarked.contains(place)) {
      await ref.delete();
      setState(() => bookmarked.remove(place));
    } else {
      await ref.set({'place': place, 'addedAt': FieldValue.serverTimestamp()});
      setState(() => bookmarked.add(place));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Help'),
        backgroundColor: Colors.red.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _globalEmergencySection(),
            const SizedBox(height: 24),
            ...categories.entries.map(
              (entry) => _categorySection(entry.key, entry.value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _globalEmergencySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Global Emergency Numbers',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            _EmergencyChip(label: 'Police', number: '112'),
            _EmergencyChip(label: 'Ambulance', number: '108'),
            _EmergencyChip(label: 'Fire', number: '101'),
            _EmergencyChip(label: 'Women Helpline', number: '181'),
            _EmergencyChip(label: 'Tourist Helpline', number: '1800-425-46464'),
          ],
        ),
      ],
    );
  }

  Widget _categorySection(String title, List<String> places) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 140,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: places.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final place = places[i];
              final isBookmarked = bookmarked.contains(place);

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PlaceEmergencyDetailScreen(placeName: place),
                    ),
                  );
                },
                child: Container(
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.location_on,
                              size: 40,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        place,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                          IconButton(
                            icon: Icon(
                              isBookmarked
                                  ? Icons.bookmark
                                  : Icons.bookmark_border,
                              size: 16,
                              color: isBookmarked ? Colors.red : Colors.grey,
                            ),
                            onPressed: () => _toggleBookmark(place),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}

class _EmergencyChip extends StatelessWidget {
  final String label;
  final String number;

  const _EmergencyChip({required this.label, required this.number});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: Colors.red.shade50,
      label: Text('$label: $number'),
      avatar: const Icon(Icons.phone, size: 16, color: Colors.red),
    );
  }
}
