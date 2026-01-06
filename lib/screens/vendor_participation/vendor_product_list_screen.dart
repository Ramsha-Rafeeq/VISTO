// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/foundation.dart';
// import 'dart:io';
// import 'dart:typed_data';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class VendorProductListScreen extends StatefulWidget {
//   final String vendorId;
//   const VendorProductListScreen({super.key, required this.vendorId});

//   @override
//   State<VendorProductListScreen> createState() =>
//       _VendorProductListScreenState();
// }

// class _VendorProductListScreenState extends State<VendorProductListScreen> {
//   final List<Map<String, dynamic>> _products = [];
//   final ImagePicker _picker = ImagePicker();

//   void _addProduct() async {
//     final nameController = TextEditingController();
//     final priceController = TextEditingController();
//     File? imageFile;
//     Uint8List? webImage;

//     await showDialog(
//       context: context,
//       builder: (dialogContext) => StatefulBuilder(
//         builder: (context, setDialogState) => AlertDialog(
//           title: const Text('Add Product'),
//           content: SingleChildScrollView(
//             child: Column(
//               children: [
//                 TextField(
//                   controller: nameController,
//                   decoration: const InputDecoration(labelText: 'Product Name'),
//                 ),
//                 const SizedBox(height: 8),
//                 TextField(
//                   controller: priceController,
//                   decoration: const InputDecoration(labelText: 'Price'),
//                   keyboardType: TextInputType.number,
//                 ),
//                 const SizedBox(height: 8),
//                 GestureDetector(
//                   onTap: () async {
//                     final picked = await _picker.pickImage(
//                       source: ImageSource.gallery,
//                     );
//                     if (picked != null) {
//                       if (kIsWeb) {
//                         final bytes = await picked.readAsBytes();
//                         setDialogState(() => webImage = bytes);
//                       } else {
//                         setDialogState(() => imageFile = File(picked.path));
//                       }
//                     }
//                   },
//                   child: Container(
//                     height: 100,
//                     width: double.infinity,
//                     color: Colors.grey[200],
//                     child: (kIsWeb ? webImage == null : imageFile == null)
//                         ? const Icon(
//                             Icons.add_a_photo,
//                             color: Colors.grey,
//                             size: 40,
//                           )
//                         : kIsWeb
//                         ? Image.memory(webImage!, fit: BoxFit.cover)
//                         : Image.file(imageFile!, fit: BoxFit.cover),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(dialogContext),
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () async {
//                 if (nameController.text.isNotEmpty &&
//                     priceController.text.isNotEmpty &&
//                     (kIsWeb ? webImage != null : imageFile != null)) {
//                   String? imageUrl;
//                   if (kIsWeb) {
//                     final ref = FirebaseStorage.instance.ref().child(
//                       'products/${DateTime.now().millisecondsSinceEpoch}',
//                     );
//                     await ref.putData(webImage!);
//                     imageUrl = await ref.getDownloadURL();
//                   } else {
//                     final ref = FirebaseStorage.instance.ref().child(
//                       'products/${DateTime.now().millisecondsSinceEpoch}.jpg',
//                     );
//                     await ref.putFile(imageFile!);
//                     imageUrl = await ref.getDownloadURL();
//                   }

//                   await FirebaseFirestore.instance
//                       .collection('vendors')
//                       .doc(widget.vendorId)
//                       .collection('products')
//                       .add({
//                         'name': nameController.text.trim(),
//                         'price': priceController.text.trim(),
//                         'imageUrl': imageUrl,
//                         'createdAt': FieldValue.serverTimestamp(),
//                       });

//                   setState(() {
//                     _products.add({
//                       'name': nameController.text,
//                       'price': priceController.text,
//                       'imageUrl': imageUrl,
//                     });
//                   });

//                   Navigator.pop(dialogContext);
//                 }
//               },
//               child: const Text('Add'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _editProduct(int index) {
//     // Optional: implement editing
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My Products'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: _products.length,
//         itemBuilder: (_, i) {
//           final product = _products[i];
//           return Card(
//             margin: const EdgeInsets.only(bottom: 12),
//             child: ListTile(
//               leading: Image.network(
//                 product['imageUrl'],
//                 width: 50,
//                 height: 50,
//                 fit: BoxFit.cover,
//               ),
//               title: Text(product['name']),
//               subtitle: Text('₹ ${product['price']}'),
//               trailing: IconButton(
//                 icon: const Icon(Icons.edit),
//                 onPressed: () => _editProduct(i),
//               ),
//             ),
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.deepPurple,
//         child: const Icon(Icons.add),
//         onPressed: _addProduct,
//       ),
//     );
//   }
// }

// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter/foundation.dart';

// class VendorProductListScreen extends StatefulWidget {
//   final Map<String, dynamic> vendor;

//   const VendorProductListScreen({super.key, required this.vendor});

//   @override
//   State<VendorProductListScreen> createState() =>
//       _VendorProductListScreenState();
// }

// class _VendorProductListScreenState extends State<VendorProductListScreen> {
//   final List<Map<String, dynamic>> _products = [];
//   final ImagePicker _picker = ImagePicker();

//   void _addProduct() async {
//     final nameController = TextEditingController();
//     final priceController = TextEditingController();
//     Uint8List? webImage;

//     await showDialog(
//       context: context,
//       builder: (dialogContext) => StatefulBuilder(
//         builder: (context, setDialogState) => AlertDialog(
//           title: const Text('Add Product'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: nameController,
//                 decoration: const InputDecoration(labelText: 'Product Name'),
//               ),
//               const SizedBox(height: 8),
//               TextField(
//                 controller: priceController,
//                 decoration: const InputDecoration(labelText: 'Price'),
//                 keyboardType: TextInputType.number,
//               ),
//               const SizedBox(height: 8),
//               GestureDetector(
//                 onTap: () async {
//                   final picked = await _picker.pickImage(
//                     source: ImageSource.gallery,
//                   );
//                   if (picked != null) {
//                     if (kIsWeb) {
//                       final bytes = await picked.readAsBytes();
//                       setDialogState(() => webImage = bytes);
//                     }
//                   }
//                 },
//                 child: Container(
//                   height: 100,
//                   width: double.infinity,
//                   color: Colors.grey[200],
//                   child: webImage == null
//                       ? const Icon(Icons.add_a_photo, size: 40)
//                       : Image.memory(webImage!, fit: BoxFit.cover),
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(dialogContext),
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 if (nameController.text.isNotEmpty &&
//                     priceController.text.isNotEmpty &&
//                     webImage != null) {
//                   setState(() {
//                     _products.add({
//                       'name': nameController.text.trim(),
//                       'price': priceController.text.trim(),
//                       'image': webImage,
//                     });
//                   });
//                   Navigator.pop(dialogContext);
//                 }
//               },
//               child: const Text('Add'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My Products'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: _products.length,
//         itemBuilder: (_, i) {
//           final product = _products[i];
//           return Card(
//             margin: const EdgeInsets.only(bottom: 12),
//             child: ListTile(
//               leading: Image.memory(
//                 product['image'],
//                 width: 50,
//                 height: 50,
//                 fit: BoxFit.cover,
//               ),
//               title: Text(product['name']),
//               subtitle: Text('₹ ${product['price']}'),
//             ),
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.deepPurple,
//         child: const Icon(Icons.add),
//         onPressed: _addProduct,
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'vendor_registration_screen.dart';

// class VendorProductListScreen extends StatefulWidget {
//   final int vendorIndex;
//   const VendorProductListScreen({super.key, required this.vendorIndex});

//   @override
//   State<VendorProductListScreen> createState() =>
//       _VendorProductListScreenState();
// }

// class _VendorProductListScreenState extends State<VendorProductListScreen> {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _priceController = TextEditingController();

//   void _addProduct() {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text('Add Product'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               controller: _nameController,
//               decoration: const InputDecoration(labelText: 'Product Name'),
//             ),
//             TextField(
//               controller: _priceController,
//               decoration: const InputDecoration(labelText: 'Price'),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               final product = {
//                 'name': _nameController.text.trim(),
//                 'price': _priceController.text.trim(),
//               };
//               setState(() {
//                 vendors[widget.vendorIndex]['products'].add(product);
//               });
//               _nameController.clear();
//               _priceController.clear();
//               Navigator.pop(context);
//             },
//             child: const Text('Add'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final products = vendors[widget.vendorIndex]['products'] as List;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('My Products'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(16),
//         itemCount: products.length,
//         itemBuilder: (_, i) {
//           final product = products[i];
//           return Card(
//             margin: const EdgeInsets.only(bottom: 12),
//             child: ListTile(
//               title: Text(product['name']),
//               subtitle: Text('₹ ${product['price']}'),
//             ),
//           );
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _addProduct,
//         backgroundColor: Colors.deepPurple,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }

import 'dart:typed_data';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'vendor_registration_screen.dart';

class VendorProductListScreen extends StatefulWidget {
  final int vendorIndex;
  const VendorProductListScreen({super.key, required this.vendorIndex});

  @override
  State<VendorProductListScreen> createState() =>
      _VendorProductListScreenState();
}

class _VendorProductListScreenState extends State<VendorProductListScreen> {
  final ImagePicker _picker = ImagePicker();

  void _addProduct() async {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController priceController = TextEditingController();
    File? imageFile;
    Uint8List? webImage;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setStateDialog) => AlertDialog(
          title: const Text('Add Product'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Product Name'),
                ),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: 'Price'),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () async {
                    final XFile? picked = await _picker.pickImage(
                      source: ImageSource.gallery,
                    );
                    if (picked != null) {
                      if (kIsWeb) {
                        webImage = await picked.readAsBytes();
                      } else {
                        imageFile = File(picked.path);
                      }
                      setStateDialog(() {});
                    }
                  },
                  child: Container(
                    height: 100,
                    width: double.infinity,
                    color: Colors.grey[200],
                    child: (kIsWeb ? webImage == null : imageFile == null)
                        ? const Icon(Icons.add_a_photo, size: 40)
                        : kIsWeb
                        ? Image.memory(webImage!, fit: BoxFit.cover)
                        : Image.file(imageFile!, fit: BoxFit.cover),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isEmpty || priceController.text.isEmpty)
                  return;

                final product = {
                  'name': nameController.text.trim(),
                  'price': priceController.text.trim(),
                  'image': kIsWeb ? webImage : imageFile,
                };

                setState(() {
                  vendors[widget.vendorIndex]['products'].add(product);
                });
                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final products = vendors[widget.vendorIndex]['products'] as List;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Products'),
        backgroundColor: Colors.deepPurple,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (_, i) {
          final product = products[i];
          Widget imageWidget;

          if (kIsWeb && product['image'] != null) {
            imageWidget = Image.memory(
              product['image'],
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            );
          } else if (!kIsWeb && product['image'] != null) {
            imageWidget = Image.file(
              product['image'],
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            );
          } else {
            imageWidget = const SizedBox(width: 50, height: 50);
          }

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: imageWidget,
              title: Text(product['name']),
              subtitle: Text('₹ ${product['price']}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addProduct,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add),
      ),
    );
  }
}
