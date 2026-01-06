// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class VendorMapScreen extends StatefulWidget {
//   const VendorMapScreen({super.key});

//   @override
//   State<VendorMapScreen> createState() => _VendorMapScreenState();
// }

// class _VendorMapScreenState extends State<VendorMapScreen> {
//   late GoogleMapController mapController;
//   final LatLng _initialPosition = const LatLng(17.3850, 78.4867);
//   final Set<Marker> _markers = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadVendors();
//   }

//   Future<void> _loadVendors() async {
//     final snapshot = await FirebaseFirestore.instance
//         .collection('vendors')
//         .get();
//     for (var doc in snapshot.docs) {
//       final data = doc.data();
//       _markers.add(
//         Marker(
//           markerId: MarkerId(doc.id),
//           position: LatLng(data['lat'], data['lng']),
//           infoWindow: InfoWindow(
//             title: data['name'],
//             snippet: '${data['category']} Verified',
//           ),
//         ),
//       );
//     }
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Verified Vendors Map'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: _initialPosition,
//           zoom: 14,
//         ),
//         markers: _markers,
//         onMapCreated: (controller) => mapController = controller,
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class VendorMapScreen extends StatefulWidget {
//   final List<Map<String, dynamic>> vendors;
//   const VendorMapScreen({super.key, required this.vendors});

//   @override
//   State<VendorMapScreen> createState() => _VendorMapScreenState();
// }

// class _VendorMapScreenState extends State<VendorMapScreen> {
//   late GoogleMapController mapController;
//   final LatLng _initialPosition = const LatLng(17.3850, 78.4867);
//   final Set<Marker> _markers = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadVendors();
//   }

//   void _loadVendors() {
//     for (var vendor in widget.vendors) {
//       _markers.add(
//         Marker(
//           markerId: MarkerId(vendor['id']),
//           position: LatLng(vendor['lat'], vendor['lng']),
//           infoWindow: InfoWindow(
//             title: vendor['name'],
//             snippet: '${vendor['category']}',
//           ),
//         ),
//       );
//     }
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Map of Vendors'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: _initialPosition,
//           zoom: 14,
//         ),
//         markers: _markers,
//         onMapCreated: (controller) => mapController = controller,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class VendorMapScreen extends StatelessWidget {
  const VendorMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Map'),
        backgroundColor: Colors.deepPurple,
      ),
      body: const Center(child: Text('Map not implemented yet')),
    );
  }
}
