// import 'package:flutter/material.dart';
// import 'screens/splash/splash_screen.dart';

// class VistoApp extends StatelessWidget {
//   const VistoApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'VISTO',
//       theme: ThemeData(
//         useMaterial3: false,
//         scaffoldBackgroundColor: const Color(0xFFF9FFF6),
//         primaryColor: const Color(0xFF2E7D32),
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
//       ),
//       home: const SplashScreen(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/students/student_entry_screen.dart';
import 'screens/students/student_dashboard.dart';
import 'screens/students/submit_price_screen.dart';
import 'screens/students/rewards_screen.dart';
import 'screens/students/badge_collection_screen.dart';
import 'screens/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // initialize Firebase
  runApp(const VistoApp());
}

class VistoApp extends StatelessWidget {
  const VistoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VISTO',
      theme: ThemeData(
        useMaterial3: false,
        scaffoldBackgroundColor: const Color(0xFFF9FFF6),
        primaryColor: const Color(0xFF2E7D32),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2E7D32)),
      ),
      initialRoute: '/splash', // start with splash
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/entry': (context) => const StudentEntryScreen(),
        '/dashboard': (context) => const StudentDashboard(),
        '/submit': (context) => const SubmitPriceScreen(),
        '/rewards': (context) => const RewardsScreen(),
        '/badges': (context) => const BadgeCollectionScreen(),
      },
    );
  }
}
