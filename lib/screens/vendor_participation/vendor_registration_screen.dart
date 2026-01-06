// import 'dart:typed_data';
// import 'package:flutter/foundation.dart'; // for kIsWeb
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'vendor_dashboard_screen.dart';

// class VendorRegistrationScreen extends StatefulWidget {
//   const VendorRegistrationScreen({super.key});

//   @override
//   State<VendorRegistrationScreen> createState() =>
//       _VendorRegistrationScreenState();
// }

// class _VendorRegistrationScreenState extends State<VendorRegistrationScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _contactController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();

//   String _category = 'Shop';
//   Uint8List? _webImage; // Web-compatible image
//   final ImagePicker _picker = ImagePicker();

//   final List<String> categories = [
//     'Shop',
//     'Restaurant',
//     'Hotel',
//     'Guide',
//     'Other',
//   ];

//   Future<void> _pickImage() async {
//     final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       if (kIsWeb) {
//         _webImage = await picked.readAsBytes();
//       }
//       setState(() {});
//     }
//   }

//   Future<void> _registerVendor() async {
//     if (!_formKey.currentState!.validate()) return;

//     if (_webImage == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please upload a shop image')),
//       );
//       return;
//     }

//     try {
//       // Upload image to Firebase Storage
//       final ref = FirebaseStorage.instance.ref().child(
//         'vendors/${DateTime.now().millisecondsSinceEpoch}.jpg',
//       );

//       final uploadTask = ref.putData(_webImage!);
//       final snapshot = await uploadTask;
//       final imageUrl = await snapshot.ref.getDownloadURL();

//       // Save vendor info to Firestore
//       final vendorDoc = FirebaseFirestore.instance.collection('vendors').doc();
//       await vendorDoc.set({
//         'name': _nameController.text.trim(),
//         'contact': _contactController.text.trim(),
//         'location': _locationController.text.trim(),
//         'category': _category,
//         'imageUrl': imageUrl,
//         'lat': 17.3850,
//         'lng': 78.4867,
//         'createdAt': FieldValue.serverTimestamp(),
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Vendor Registered Successfully!')),
//       );

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => VendorDashboardScreen(vendorId: vendorDoc.id),
//         ),
//       );
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text('Error: $e')));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Vendor Registration'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.deepPurple[100],
//                   backgroundImage: _webImage != null
//                       ? MemoryImage(_webImage!)
//                       : null,
//                   child: _webImage == null
//                       ? const Icon(
//                           Icons.camera_alt,
//                           size: 40,
//                           color: Colors.white,
//                         )
//                       : null,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _nameController,
//                 decoration: const InputDecoration(
//                   labelText: 'Vendor / Shop Name',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter shop name' : null,
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _contactController,
//                 decoration: const InputDecoration(
//                   labelText: 'Contact Number',
//                   border: OutlineInputBorder(),
//                 ),
//                 keyboardType: TextInputType.phone,
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter contact' : null,
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _locationController,
//                 decoration: const InputDecoration(
//                   labelText: 'Location / Address',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter location' : null,
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 value: _category,
//                 items: categories
//                     .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                     .toList(),
//                 onChanged: (v) => setState(() => _category = v!),
//                 decoration: const InputDecoration(
//                   labelText: 'Category',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple,
//                     padding: const EdgeInsets.all(16),
//                   ),
//                   onPressed: _registerVendor,
//                   child: const Text('Register & Go to Dashboard'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:typed_data';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'vendor_dashboard_screen.dart';

// class VendorRegistrationScreen extends StatefulWidget {
//   const VendorRegistrationScreen({super.key});

//   @override
//   State<VendorRegistrationScreen> createState() =>
//       _VendorRegistrationScreenState();
// }

// class _VendorRegistrationScreenState extends State<VendorRegistrationScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _contactController = TextEditingController();
//   final TextEditingController _locationController = TextEditingController();

//   String _category = 'Shop';
//   Uint8List? _webImage;
//   final ImagePicker _picker = ImagePicker();

//   final List<String> categories = [
//     'Shop',
//     'Restaurant',
//     'Hotel',
//     'Guide',
//     'Other',
//   ];

//   Future<void> _pickImage() async {
//     final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
//     if (picked != null) {
//       if (kIsWeb) {
//         _webImage = await picked.readAsBytes();
//       }
//       setState(() {});
//     }
//   }

//   void _registerVendor() {
//     if (!_formKey.currentState!.validate()) return;

//     if (_webImage == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please upload a shop image')),
//       );
//       return;
//     }

//     // Save vendor info locally (in memory)
//     final vendor = {
//       'id': DateTime.now().millisecondsSinceEpoch.toString(),
//       'name': _nameController.text.trim(),
//       'contact': _contactController.text.trim(),
//       'location': _locationController.text.trim(),
//       'category': _category,
//       'image': _webImage,
//       'lat': 17.3850,
//       'lng': 78.4867,
//     };

//     // Navigate to dashboard and pass vendor info
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => VendorDashboardScreen(vendor: vendor)),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Vendor Registration'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.deepPurple[100],
//                   backgroundImage: _webImage != null
//                       ? MemoryImage(_webImage!)
//                       : null,
//                   child: _webImage == null
//                       ? const Icon(
//                           Icons.camera_alt,
//                           size: 40,
//                           color: Colors.white,
//                         )
//                       : null,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _nameController,
//                 decoration: const InputDecoration(
//                   labelText: 'Vendor / Shop Name',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter shop name' : null,
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _contactController,
//                 decoration: const InputDecoration(
//                   labelText: 'Contact Number',
//                   border: OutlineInputBorder(),
//                 ),
//                 keyboardType: TextInputType.phone,
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter contact' : null,
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _locationController,
//                 decoration: const InputDecoration(
//                   labelText: 'Location / Address',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter location' : null,
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 value: _category,
//                 items: categories
//                     .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                     .toList(),
//                 onChanged: (v) => setState(() => _category = v!),
//                 decoration: const InputDecoration(
//                   labelText: 'Category',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple,
//                     padding: const EdgeInsets.all(16),
//                   ),
//                   onPressed: _registerVendor,
//                   child: const Text('Register & Go to Dashboard'),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'vendor_dashboard_screen.dart';

// // In-memory storage
// List<Map<String, dynamic>> vendors = [];

// class VendorRegistrationScreen extends StatefulWidget {
//   const VendorRegistrationScreen({super.key});

//   @override
//   State<VendorRegistrationScreen> createState() =>
//       _VendorRegistrationScreenState();
// }

// class _VendorRegistrationScreenState extends State<VendorRegistrationScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _contactController = TextEditingController();
//   String _category = 'Shop';

//   final List<String> categories = [
//     'Shop',
//     'Restaurant',
//     'Hotel',
//     'Guide',
//     'Other',
//   ];

//   void _registerVendor() {
//     if (!_formKey.currentState!.validate()) return;

//     final vendor = {
//       'name': _nameController.text.trim(),
//       'contact': _contactController.text.trim(),
//       'category': _category,
//       'products': [],
//     };

//     vendors.add(vendor);

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (_) => VendorDashboardScreen(vendorIndex: vendors.length - 1),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Vendor Registration'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _nameController,
//                 decoration: const InputDecoration(
//                   labelText: 'Vendor / Shop Name',
//                 ),
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter shop name' : null,
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _contactController,
//                 decoration: const InputDecoration(labelText: 'Contact Number'),
//                 validator: (v) =>
//                     v == null || v.isEmpty ? 'Enter contact' : null,
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 value: _category,
//                 items: categories
//                     .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                     .toList(),
//                 onChanged: (v) => setState(() => _category = v!),
//                 decoration: const InputDecoration(labelText: 'Category'),
//               ),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: _registerVendor,
//                   child: const Text('Register & Go to Dashboard'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'vendor_dashboard_screen.dart';

// In-memory storage
List<Map<String, dynamic>> vendors = [];

class VendorRegistrationScreen extends StatefulWidget {
  const VendorRegistrationScreen({super.key});

  @override
  State<VendorRegistrationScreen> createState() =>
      _VendorRegistrationScreenState();
}

class _VendorRegistrationScreenState extends State<VendorRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  String _category = 'Shop';
  Uint8List? _webImage; // For web image preview
  final ImagePicker _picker = ImagePicker();

  final List<String> categories = [
    'Shop',
    'Restaurant',
    'Hotel',
    'Guide',
    'Other',
  ];

  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      if (kIsWeb) {
        _webImage = await picked.readAsBytes();
      }
      setState(() {});
    }
  }

  void _registerVendor() {
    if (!_formKey.currentState!.validate()) return;
    if (_webImage == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please pick an image')));
      return;
    }

    final vendor = {
      'name': _nameController.text.trim(),
      'contact': _contactController.text.trim(),
      'category': _category,
      'image': _webImage,
      'products': [],
    };

    vendors.add(vendor);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => VendorDashboardScreen(vendorIndex: vendors.length - 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Registration'),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.deepPurple[100],
                  backgroundImage: _webImage != null
                      ? MemoryImage(_webImage!)
                      : null,
                  child: _webImage == null
                      ? const Icon(
                          Icons.camera_alt,
                          size: 40,
                          color: Colors.white,
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Vendor / Shop Name',
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter shop name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(labelText: 'Contact Number'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter contact' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _category,
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v!),
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _registerVendor,
                  child: const Text('Register & Go to Dashboard'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
