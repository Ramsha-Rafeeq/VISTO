import 'dart:async';
import 'package:flutter/material.dart';
import '../auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool showTagline = false;

  @override
  void initState() {
    super.initState();

    // Show tagline after 2 seconds
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      setState(() {
        showTagline = true;
      });
    });

    // Navigate to Login screen after 4 seconds
    Timer(const Duration(seconds: 4), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2E7D32), // Green background
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // VISTO TITLE (shows immediately)
            Text(
              'VISTO',
              style: const TextStyle(
                fontSize: 44,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 2.5,
              ),
            ),

            const SizedBox(height: 12),

            // TAGLINE (appears after delay)
            AnimatedOpacity(
              opacity: showTagline ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeIn,
              child: const Text(
                'Explore India, worry-free!',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color.fromARGB(180, 255, 255, 255),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
