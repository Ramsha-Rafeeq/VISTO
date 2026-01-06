// import 'package:flutter/material.dart';

// class SubmitPriceScreen extends StatefulWidget {
//   const SubmitPriceScreen({super.key});

//   @override
//   State<SubmitPriceScreen> createState() => _SubmitPriceScreenState();
// }

// class _SubmitPriceScreenState extends State<SubmitPriceScreen> {
//   String category = '';

//   final Map<String, TextEditingController> c = {
//     'place': TextEditingController(),
//     'item': TextEditingController(),
//     'type': TextEditingController(),
//     'price': TextEditingController(),
//     'from': TextEditingController(),
//     'to': TextEditingController(),
//     'brand': TextEditingController(),
//     'quantity': TextEditingController(),
//     'service': TextEditingController(),
//     'gender': TextEditingController(),
//     'area': TextEditingController(),
//   };

//   final List<Map<String, dynamic>> categories = [
//     {'name': 'Food', 'icon': Icons.fastfood},
//     {'name': 'Beverages', 'icon': Icons.local_cafe},
//     {'name': 'Transport', 'icon': Icons.directions_car},
//     {'name': 'Salon', 'icon': Icons.cut},
//     {'name': 'Shopping', 'icon': Icons.shopping_bag},
//     {'name': 'Hotel', 'icon': Icons.hotel},
//     {'name': 'Tickets', 'icon': Icons.confirmation_number},
//     {'name': 'Adventure', 'icon': Icons.hiking},
//     {'name': 'SIM', 'icon': Icons.sim_card},
//     {'name': 'Misc', 'icon': Icons.miscellaneous_services},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2E7D32),
//         title: const Text('Submit Prices'),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Choose a category',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 12),

//             /// 🔹 Pinterest-style category selection
//             Wrap(
//               spacing: 10,
//               runSpacing: 10,
//               children: categories.map((item) {
//                 final bool selected = category == item['name'];
//                 return GestureDetector(
//                   onTap: () {
//                     setState(() => category = item['name'] as String);
//                   },
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 200),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 10,
//                     ),
//                     decoration: BoxDecoration(
//                       color: selected ? Colors.green : Colors.white,
//                       borderRadius: BorderRadius.circular(30),
//                       border: Border.all(
//                         color: selected ? Colors.green : Colors.grey.shade300,
//                       ),
//                       boxShadow: selected
//                           ? [
//                               BoxShadow(
//                                 color: Colors.green.withOpacity(0.3),
//                                 blurRadius: 6,
//                               ),
//                             ]
//                           : [],
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           item['icon'] as IconData,
//                           size: 18,
//                           color: selected
//                               ? Colors.white
//                               : Colors.green.shade700,
//                         ),
//                         const SizedBox(width: 6),
//                         Text(
//                           item['name'] as String,
//                           style: TextStyle(
//                             fontWeight: FontWeight.w600,
//                             color: selected
//                                 ? Colors.white
//                                 : Colors.grey.shade800,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),

//             const SizedBox(height: 24),

//             if (category.isNotEmpty)
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.05),
//                       blurRadius: 10,
//                     ),
//                   ],
//                 ),
//                 child: _categoryForm(),
//               ),

//             const SizedBox(height: 24),

//             if (category.isNotEmpty)
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                   onPressed: () {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text('Submitted for AI validation'),
//                       ),
//                     );
//                   },
//                   child: const Text(
//                     'Submit Price',
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 Category-specific forms
//   Widget _categoryForm() {
//     switch (category) {
//       case 'Food':
//         return _form([
//           _field('Restaurant / Stall Name', 'place'),
//           _field('Item Type (Veg / Non-Veg)', 'type'),
//           _field('Item Name', 'item'),
//           _field('Price (₹)', 'price', number: true),
//           _field('Area / Landmark', 'area'),
//         ]);

//       case 'Beverages':
//         return _form([
//           _field('Item Name', 'item'),
//           _field('Brand / Shop Name', 'brand'),
//           _field('Quantity (ml)', 'quantity'),
//           _field('Price (₹)', 'price', number: true),
//           _field('Area / Landmark', 'area'),
//         ]);

//       case 'Transport':
//         return _form([
//           _field('Transport Type (Auto / Cab / Bus)', 'type'),
//           _field('From Location', 'from'),
//           _field('To Location', 'to'),
//           _field('Fare Paid (₹)', 'price', number: true),
//         ]);

//       /// ✅ CORRECTED HOTEL DATA
//       case 'Hotel':
//         return _form([
//           _field('Hotel Name', 'place'),
//           _field('Room Type (Single / Double / Dorm)', 'type'),
//           _field('Price per Night (₹)', 'price', number: true),
//           _field('Number of Guests', 'quantity'),
//           _field('Area / Landmark', 'area'),
//         ]);

//       /// ✅ CORRECTED TICKET DATA
//       case 'Tickets':
//         return _form([
//           _field('Attraction / Event Name', 'item'),
//           _field('Ticket Type (Adult / Child / Student)', 'type'),
//           _field('Ticket Price (₹)', 'price', number: true),
//           _field('City / Area', 'area'),
//         ]);

//       /// ✅ CORRECTED ADVENTURE DATA
//       case 'Adventure':
//         return _form([
//           _field('Activity Name (Boating / Trekking)', 'item'),
//           _field('Operator / Location Name', 'place'),
//           _field('Duration (e.g. 30 mins, 2 hrs)', 'quantity'),
//           _field('Price per Person (₹)', 'price', number: true),
//           _field('Area / Landmark', 'area'),
//         ]);

//       default:
//         return _form([
//           _field('Service / Item Name', 'item'),
//           _field('Place / Provider', 'place'),
//           _field('Price (₹)', 'price', number: true),
//           _field('Area / Landmark', 'area'),
//         ]);
//     }
//   }

//   Widget _form(List<Widget> fields) {
//     return Column(children: fields);
//   }

//   /// 🔹 Improved readable text fields
//   Widget _field(String hint, String key, {bool number = false}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: TextField(
//         controller: c[key],
//         keyboardType: number ? TextInputType.number : TextInputType.text,
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: TextStyle(
//             color: Colors.grey.shade700, // darker, readable
//             fontWeight: FontWeight.w500,
//           ),
//           filled: true,
//           fillColor: Colors.grey.shade50,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: BorderSide(color: Colors.grey.shade300),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(14),
//             borderSide: const BorderSide(color: Colors.green, width: 1.5),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'rewards_screen.dart';
import 'badge_collection_screen.dart';

class SubmitPriceScreen extends StatefulWidget {
  const SubmitPriceScreen({super.key});

  @override
  State<SubmitPriceScreen> createState() => _SubmitPriceScreenState();
}

class _SubmitPriceScreenState extends State<SubmitPriceScreen> {
  String category = '';

  final Map<String, TextEditingController> c = {
    'place': TextEditingController(),
    'item': TextEditingController(),
    'type': TextEditingController(),
    'price': TextEditingController(),
    'from': TextEditingController(),
    'to': TextEditingController(),
    'brand': TextEditingController(),
    'quantity': TextEditingController(),
    'service': TextEditingController(),
    'gender': TextEditingController(),
    'area': TextEditingController(),
  };

  final List<Map<String, dynamic>> categories = [
    {'name': 'Food', 'icon': Icons.fastfood},
    {'name': 'Beverages', 'icon': Icons.local_cafe},
    {'name': 'Transport', 'icon': Icons.directions_car},
    {'name': 'Salon', 'icon': Icons.cut},
    {'name': 'Shopping', 'icon': Icons.shopping_bag},
    {'name': 'Hotel', 'icon': Icons.hotel},
    {'name': 'Tickets', 'icon': Icons.confirmation_number},
    {'name': 'Adventure', 'icon': Icons.hiking},
    {'name': 'SIM', 'icon': Icons.sim_card},
    {'name': 'Misc', 'icon': Icons.miscellaneous_services},
  ];

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  String studentPhone = '';

  @override
  void initState() {
    super.initState();
    _loadStudentPhone();
  }

  Future<void> _loadStudentPhone() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      studentPhone = prefs.getString('phone') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('Submit Prices'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Choose a category',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            /// 🔹 Pinterest-style category selection
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: categories.map((item) {
                final bool selected = category == item['name'];
                return GestureDetector(
                  onTap: () {
                    setState(() => category = item['name'] as String);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? Colors.green : Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: selected ? Colors.green : Colors.grey.shade300,
                      ),
                      boxShadow: selected
                          ? [
                              BoxShadow(
                                color: Colors.green.withOpacity(0.3),
                                blurRadius: 6,
                              ),
                            ]
                          : [],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          item['icon'] as IconData,
                          size: 18,
                          color: selected
                              ? Colors.white
                              : Colors.green.shade700,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          item['name'] as String,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? Colors.white
                                : Colors.grey.shade800,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            if (category.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: _categoryForm(),
              ),

            const SizedBox(height: 24),

            if (category.isNotEmpty)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _submitPrice,
                  child: const Text(
                    'Submit Price',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// 🔹 Category-specific forms
  Widget _categoryForm() {
    switch (category) {
      case 'Food':
        return _form([
          _field('Restaurant / Stall Name', 'place'),
          _field('Item Type (Veg / Non-Veg)', 'type'),
          _field('Item Name', 'item'),
          _field('Price (₹)', 'price', number: true),
          _field('Area / Landmark', 'area'),
        ]);

      case 'Beverages':
        return _form([
          _field('Item Name', 'item'),
          _field('Brand / Shop Name', 'brand'),
          _field('Quantity (ml)', 'quantity'),
          _field('Price (₹)', 'price', number: true),
          _field('Area / Landmark', 'area'),
        ]);

      case 'Transport':
        return _form([
          _field('Transport Type (Auto / Cab / Bus)', 'type'),
          _field('From Location', 'from'),
          _field('To Location', 'to'),
          _field('Fare Paid (₹)', 'price', number: true),
        ]);

      case 'Hotel':
        return _form([
          _field('Hotel Name', 'place'),
          _field('Room Type (Single / Double / Dorm)', 'type'),
          _field('Price per Night (₹)', 'price', number: true),
          _field('Number of Guests', 'quantity'),
          _field('Area / Landmark', 'area'),
        ]);

      case 'Tickets':
        return _form([
          _field('Attraction / Event Name', 'item'),
          _field('Ticket Type (Adult / Child / Student)', 'type'),
          _field('Ticket Price (₹)', 'price', number: true),
          _field('City / Area', 'area'),
        ]);

      case 'Adventure':
        return _form([
          _field('Activity Name (Boating / Trekking)', 'item'),
          _field('Operator / Location Name', 'place'),
          _field('Duration (e.g. 30 mins, 2 hrs)', 'quantity'),
          _field('Price per Person (₹)', 'price', number: true),
          _field('Area / Landmark', 'area'),
        ]);

      default:
        return _form([
          _field('Service / Item Name', 'item'),
          _field('Place / Provider', 'place'),
          _field('Price (₹)', 'price', number: true),
          _field('Area / Landmark', 'area'),
        ]);
    }
  }

  Widget _form(List<Widget> fields) {
    return Column(children: fields);
  }

  /// 🔹 Improved readable text fields
  Widget _field(String hint, String key, {bool number = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: c[key],
        keyboardType: number ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.green, width: 1.5),
          ),
        ),
      ),
    );
  }

  /// 🔹 Firestore submission
  Future<void> _submitPrice() async {
    if (studentPhone.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Student phone not found!')));
      return;
    }

    // Collect data from fields
    final Map<String, dynamic> data = {};
    c.forEach((key, controller) {
      if (controller.text.trim().isNotEmpty) {
        data[key] = controller.text.trim();
      }
    });

    data['category'] = category;
    data['studentPhone'] = studentPhone;
    data['submittedAt'] = FieldValue.serverTimestamp();

    try {
      // Add submission to 'submissions' collection
      await _db.collection('submissions').add(data);

      // Increment student's contributions and points
      final studentRef = _db.collection('students').doc(studentPhone);
      await studentRef.update({
        'contributions': FieldValue.increment(1),
        'points': FieldValue.increment(10),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Price submitted successfully!')),
      );

      // Clear fields
      c.forEach((key, controller) => controller.clear());
      setState(() => category = '');
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error submitting price: $e')));
    }
  }

  @override
  void dispose() {
    c.forEach((key, controller) => controller.dispose());
    super.dispose();
  }
}
