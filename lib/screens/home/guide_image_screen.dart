import 'package:flutter/material.dart';

class GuideImageScreen extends StatelessWidget {
  final String placeName;
  final String guideImagePath;

  const GuideImageScreen({
    super.key,
    required this.placeName,
    required this.guideImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.black, // optional: dark background for full-screen
      appBar: AppBar(
        title: Text('$placeName Guide'),
        backgroundColor: const Color(0xFF2E7D32),
      ),
      body: Center(
        child: InteractiveViewer(
          maxScale: 5.0, // allows zoom up to 5x
          minScale: 1.0,
          child: Image.asset(
            guideImagePath,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit
                .contain, // keeps aspect ratio, fills screen as much as possible
          ),
        ),
      ),
    );
  }
}
