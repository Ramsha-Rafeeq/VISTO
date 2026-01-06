import 'package:flutter/material.dart';
import '../../services/firebase_service.dart'; // Make sure this exists

class PlaceQueryScreen extends StatefulWidget {
  final String placeName;
  const PlaceQueryScreen({super.key, required this.placeName});

  @override
  State<PlaceQueryScreen> createState() => _PlaceQueryScreenState();
}

class _PlaceQueryScreenState extends State<PlaceQueryScreen> {
  final TextEditingController queryController = TextEditingController();
  String responseText = '';
  bool isLoading = false;

  Future<void> _sendQuery() async {
    final query = queryController.text.trim();
    if (query.isEmpty) return;

    setState(() => isLoading = true);

    // Call Firestore service (you need to create this)
    final result = await FirestoreService.queryPrice(
      place: widget.placeName,
      query: query,
    );

    setState(() {
      responseText = result;
      isLoading = false;
      queryController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.placeName),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: responseText.isEmpty
                  ? const Center(child: Text('Ask anything about prices here'))
                  : Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Text(responseText),
                    ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: queryController,
                    decoration: InputDecoration(
                      hintText: 'Ask price for item...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: _sendQuery,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.send, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
