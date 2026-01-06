// import 'package:flutter/material.dart';
// import '../../utils/app_colors.dart';
// import 'student_dashboard.dart';
// import '../../utils/preferences.dart';

// class StudentEntryScreen extends StatefulWidget {
//   const StudentEntryScreen({super.key});

//   @override
//   State<StudentEntryScreen> createState() => _StudentEntryScreenState();
// }

// class _StudentEntryScreenState extends State<StudentEntryScreen> {
//   // Controllers for form fields
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController collegeController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();
//   final TextEditingController phoneController = TextEditingController();

//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _checkRegistration();
//   }

//   // Check if student is already registered
//   Future<void> _checkRegistration() async {
//     bool registered = await Prefs.isStudentRegistered();
//     if (registered) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const StudentDashboard()),
//       );
//     } else {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Show loading indicator while checking registration
//     if (isLoading) {
//       return const Scaffold(body: Center(child: CircularProgressIndicator()));
//     }

//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: const Text('Student Registration'),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(20),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Register as Student',
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 20),
//               _field('Name', nameController),
//               _field('College', collegeController),
//               _field('City', cityController),
//               _field('Phone Number', phoneController),
//               const SizedBox(height: 30),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: _submitData,
//                   child: const Text('Continue'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // Widget for input fields
//   Widget _field(String hint, TextEditingController controller) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: TextField(
//         controller: controller,
//         decoration: InputDecoration(
//           hintText: hint,
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(10),
//             borderSide: BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }

//   // Save data and navigate to dashboard
//   Future<void> _submitData() async {
//     String name = nameController.text.trim();
//     String college = collegeController.text.trim();
//     String city = cityController.text.trim();
//     String phone = phoneController.text.trim();

//     if (name.isEmpty || college.isEmpty || city.isEmpty || phone.isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
//       return;
//     }

//     await Prefs.saveStudentData(
//       name: name,
//       college: college,
//       city: city,
//       phone: phone,
//     );

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const StudentDashboard()),
//     );
//   }

//   @override
//   void dispose() {
//     nameController.dispose();
//     collegeController.dispose();
//     cityController.dispose();
//     phoneController.dispose();
//     super.dispose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // <-- Firestore
import '../../utils/app_colors.dart';
import 'student_dashboard.dart';
import '../../utils/preferences.dart';

class StudentEntryScreen extends StatefulWidget {
  const StudentEntryScreen({super.key});

  @override
  State<StudentEntryScreen> createState() => _StudentEntryScreenState();
}

class _StudentEntryScreenState extends State<StudentEntryScreen> {
  // Controllers for form fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController collegeController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  bool isLoading = true;

  // Firestore instance
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    _checkRegistration();
  }

  // Check if student is already registered
  Future<void> _checkRegistration() async {
    bool registered = await Prefs.isStudentRegistered();
    if (registered) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StudentDashboard()),
      );
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator while checking registration
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('Student Registration'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Register as Student',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _field('Name', nameController),
              _field('College', collegeController),
              _field('City', cityController),
              _field('Phone Number', phoneController),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitData,
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget for input fields
  Widget _field(String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  // Save data and navigate to dashboard
  Future<void> _submitData() async {
    String name = nameController.text.trim();
    String college = collegeController.text.trim();
    String city = cityController.text.trim();
    String phone = phoneController.text.trim();

    if (name.isEmpty || college.isEmpty || city.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    // Save locally
    await Prefs.saveStudentData(
      name: name,
      college: college,
      city: city,
      phone: phone,
    );

    try {
      // Save to Firestore
      await _db.collection('students').doc(phone).set({
        'name': name,
        'college': college,
        'city': city,
        'phone': phone,
        'points': 0,
        'streak': 0,
        'contributions': 0,
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Student registered in Firestore: $phone');

      // Navigate to dashboard
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StudentDashboard()),
      );
    } catch (e) {
      debugPrint('Error saving to Firestore: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error registering student, try again')),
      );
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    collegeController.dispose();
    cityController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
