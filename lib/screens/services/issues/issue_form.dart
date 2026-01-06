// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class IssueForm extends StatefulWidget {
//   final String userId;

//   const IssueForm({super.key, required this.userId});

//   @override
//   State<IssueForm> createState() => _IssueFormState();
// }

// class _IssueFormState extends State<IssueForm> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _locationController = TextEditingController();
//   final TextEditingController _detailsController = TextEditingController();
//   final TextEditingController _contactController = TextEditingController();

//   String _placeType = "Shop";
//   bool _submitted = false;

//   File? _pickedImage; // mobile
//   Uint8List? _webImage; // web
//   final ImagePicker _picker = ImagePicker();

//   final List<String> placeTypes = [
//     "Shop",
//     "Taxi / Auto",
//     "Hotel",
//     "Guide",
//     "Other",
//   ];

//   final _db = FirebaseFirestore.instance;
//   final _storage = FirebaseStorage.instance;

//   Future<void> _pickImage() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       if (kIsWeb) {
//         final bytes = await image.readAsBytes();
//         setState(() => _webImage = bytes);
//       } else {
//         setState(() => _pickedImage = File(image.path));
//       }
//     }
//   }

//   Future<void> _submitIssue() async {
//     if (_pickedImage == null && _webImage == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please attach a picture of the issue')),
//       );
//       return;
//     }

//     if (_formKey.currentState!.validate() && !_submitted) {
//       setState(() => _submitted = true);

//       try {
//         final ref = _storage.ref().child(
//           'issues/${DateTime.now().millisecondsSinceEpoch}.jpg',
//         );

//         if (kIsWeb && _webImage != null) {
//           await ref.putData(_webImage!);
//         } else if (_pickedImage != null) {
//           await ref.putFile(_pickedImage!);
//         }

//         final imageUrl = await ref.getDownloadURL();

//         await _db
//             .collection('users')
//             .doc(widget.userId)
//             .collection('issues')
//             .add({
//               'location': _locationController.text.trim(),
//               'details': _detailsController.text.trim(),
//               'contact': _contactController.text.trim(),
//               'placeType': _placeType,
//               'imageUrl': imageUrl,
//               'createdAt': FieldValue.serverTimestamp(),
//             });

//         showDialog(
//           context: context,
//           builder: (_) => AlertDialog(
//             title: const Text("Reported Successfully"),
//             content: const Text(
//               "Your report has been submitted for internal review only.\nVisto does not publicly display complaints.",
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text("Close"),
//               ),
//             ],
//           ),
//         );

//         setState(() {
//           _submitted = false;
//           _pickedImage = null;
//           _webImage = null;
//           _locationController.clear();
//           _detailsController.clear();
//           _contactController.clear();
//           _placeType = "Shop";
//         });
//       } catch (e) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Error submitting report: $e')));
//         setState(() => _submitted = false);
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _locationController.dispose();
//     _detailsController.dispose();
//     _contactController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     Widget? imagePreview;
//     if (kIsWeb && _webImage != null) {
//       imagePreview = Image.memory(_webImage!, fit: BoxFit.cover);
//     } else if (!kIsWeb && _pickedImage != null) {
//       imagePreview = Image.file(_pickedImage!, fit: BoxFit.cover);
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Report an Issue"),
//         backgroundColor: Colors.red,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               TextFormField(
//                 controller: _locationController,
//                 decoration: const InputDecoration(
//                   labelText: "Location (required)",
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) => value == null || value.isEmpty
//                     ? "Please enter the location"
//                     : null,
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 value: _placeType,
//                 decoration: const InputDecoration(
//                   labelText: "Place Type",
//                   border: OutlineInputBorder(),
//                 ),
//                 items: placeTypes
//                     .map((e) => DropdownMenuItem(value: e, child: Text(e)))
//                     .toList(),
//                 onChanged: (value) {
//                   if (value != null) setState(() => _placeType = value);
//                 },
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _detailsController,
//                 decoration: const InputDecoration(
//                   labelText: "What happened?",
//                   border: OutlineInputBorder(),
//                 ),
//                 maxLines: 4,
//                 validator: (value) => value == null || value.isEmpty
//                     ? "Please describe the issue"
//                     : null,
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _contactController,
//                 decoration: const InputDecoration(
//                   labelText: "Contact (optional)",
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 "Attach an image (required):",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 8),
//               GestureDetector(
//                 onTap: _pickImage,
//                 child: Container(
//                   height: 150,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child:
//                       imagePreview ??
//                       const Center(child: Icon(Icons.add_a_photo, size: 40)),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               const Text(
//                 "❗ This report is for internal review only. Visto does not publicly display complaints.",
//                 style: TextStyle(color: Colors.grey),
//               ),
//               const SizedBox(height: 24),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: _submitted ? null : _submitIssue,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                   ),
//                   child: const Text("Submit Report"),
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
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class IssueForm extends StatefulWidget {
  final String userId;

  const IssueForm({super.key, required this.userId});

  @override
  State<IssueForm> createState() => _IssueFormState();
}

class _IssueFormState extends State<IssueForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _detailsController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();

  String _placeType = "Shop";
  bool _submitted = false;

  Uint8List? _webImage; // ✅ WEB image bytes
  final ImagePicker _picker = ImagePicker();

  final List<String> placeTypes = [
    "Shop",
    "Taxi / Auto",
    "Hotel",
    "Guide",
    "Other",
  ];

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // ================= IMAGE PICK =================
  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() => _webImage = bytes);
    }
  }

  // ================= SUBMIT ISSUE =================
  Future<void> _submitIssue() async {
    if (_webImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please attach a picture of the issue')),
      );
      return;
    }

    if (_formKey.currentState!.validate() && !_submitted) {
      setState(() => _submitted = true);

      try {
        // 🔹 Upload image to Firebase Storage (WEB SAFE)
        final ref = _storage.ref().child(
          'issues/${DateTime.now().millisecondsSinceEpoch}.jpg',
        );

        await ref.putData(_webImage!);
        final imageUrl = await ref.getDownloadURL();

        // 🔹 Save issue to Firestore
        await _db
            .collection('users')
            .doc(widget.userId)
            .collection('issues')
            .add({
              'location': _locationController.text.trim(),
              'details': _detailsController.text.trim(),
              'contact': _contactController.text.trim(),
              'placeType': _placeType,
              'imageUrl': imageUrl,
              'createdAt': FieldValue.serverTimestamp(),
            });

        // 🔹 SUCCESS MESSAGE
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Reported Successfully ✅"),
            content: const Text(
              "Your report has been submitted.\nOur team will review it internally.",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("OK"),
              ),
            ],
          ),
        );

        // 🔹 Reset form
        setState(() {
          _submitted = false;
          _webImage = null;
          _locationController.clear();
          _detailsController.clear();
          _contactController.clear();
          _placeType = "Shop";
        });
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error submitting report: $e')));
        setState(() => _submitted = false);
      }
    }
  }

  @override
  void dispose() {
    _locationController.dispose();
    _detailsController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Report an Issue"),
        backgroundColor: Colors.red,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: "Location (required)",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Enter location" : null,
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _placeType,
                decoration: const InputDecoration(
                  labelText: "Place Type",
                  border: OutlineInputBorder(),
                ),
                items: placeTypes
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => _placeType = v!),
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _detailsController,
                decoration: const InputDecoration(
                  labelText: "What happened?",
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (v) =>
                    v == null || v.isEmpty ? "Describe the issue" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _contactController,
                decoration: const InputDecoration(
                  labelText: "Contact (optional)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                "Attach an image (required):",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              GestureDetector(
                onTap: _pickImage,
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _webImage == null
                      ? const Center(child: Icon(Icons.add_a_photo, size: 40))
                      : Image.memory(_webImage!, fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 16),

              const Text(
                "❗ This report is for internal review only.",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitted ? null : _submitIssue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text("Submit Report"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
