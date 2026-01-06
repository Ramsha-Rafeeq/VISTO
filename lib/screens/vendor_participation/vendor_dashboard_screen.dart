// // import 'package:flutter/material.dart';
// // import 'vendor_product_list_screen.dart';
// // import 'vendor_map_screen.dart';

// // class VendorDashboardScreen extends StatelessWidget {
// //   final String vendorId;
// //   const VendorDashboardScreen({super.key, required this.vendorId});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Vendor Dashboard'),
// //         backgroundColor: Colors.deepPurple,
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             const SizedBox(height: 24),
// //             const Text(
// //               'Welcome to your Dashboard 👋',
// //               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// //             ),
// //             const SizedBox(height: 20),
// //             Row(
// //               children: [
// //                 _dashboardCard(
// //                   context,
// //                   'My Products',
// //                   Icons.list,
// //                   () => Navigator.push(
// //                     context,
// //                     MaterialPageRoute(
// //                       builder: (_) =>
// //                           VendorProductListScreen(vendorId: vendorId),
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 _dashboardCard(
// //                   context,
// //                   'Map of Vendors',
// //                   Icons.map,
// //                   () => Navigator.push(
// //                     context,
// //                     MaterialPageRoute(builder: (_) => const VendorMapScreen()),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _dashboardCard(
// //     BuildContext context,
// //     String title,
// //     IconData icon,
// //     VoidCallback onTap,
// //   ) {
// //     return Expanded(
// //       child: InkWell(
// //         onTap: onTap,
// //         borderRadius: BorderRadius.circular(16),
// //         child: Card(
// //           shape: RoundedRectangleBorder(
// //             borderRadius: BorderRadius.circular(16),
// //           ),
// //           color: Colors.deepPurple[100],
// //           child: Padding(
// //             padding: const EdgeInsets.all(24),
// //             child: Column(
// //               mainAxisSize: MainAxisSize.min,
// //               children: [
// //                 Icon(icon, size: 40, color: Colors.deepPurple),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   title,
// //                   textAlign: TextAlign.center,
// //                   style: const TextStyle(fontWeight: FontWeight.bold),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'vendor_product_list_screen.dart';
// import 'vendor_map_screen.dart';

// class VendorDashboardScreen extends StatelessWidget {
//   final String vendorId;

//   const VendorDashboardScreen({super.key, required this.vendorId});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Vendor Dashboard'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 24),
//             const Text(
//               'Welcome to your Dashboard 👋',
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),

//             Row(
//               children: [
//                 _dashboardCard(
//                   context,
//                   title: 'My Products',
//                   icon: Icons.list,
//                   onTap: () {
//                     Navigator.of(context).push(
//                       MaterialPageRoute(
//                         builder: (context) =>
//                             VendorProductListScreen(vendorId: vendorId),
//                       ),
//                     );
//                   },
//                 ),

//                 const SizedBox(width: 12),

//                 _dashboardCard(
//                   context,
//                   title: 'Map of Vendors',
//                   icon: Icons.map,
//                   onTap: () {
//                     Navigator.of(context).push(
//                       MaterialPageRoute(
//                         builder: (context) => const VendorMapScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _dashboardCard(
//     BuildContext context, {
//     required String title,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(16),
//         child: Card(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           color: Colors.deepPurple[100],
//           child: Padding(
//             padding: const EdgeInsets.all(24),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(icon, size: 40, color: Colors.deepPurple),
//                 const SizedBox(height: 8),
//                 Text(
//                   title,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'vendor_product_list_screen.dart';

// class VendorDashboardScreen extends StatelessWidget {
//   final Map<String, dynamic> vendor;

//   const VendorDashboardScreen({super.key, required this.vendor});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Vendor Dashboard'),
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 24),
//             Text(
//               'Welcome, ${vendor['name']} 👋',
//               style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),
//             Row(
//               children: [
//                 _dashboardCard(
//                   context,
//                   title: 'My Products',
//                   icon: Icons.list,
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => VendorProductListScreen(vendor: vendor),
//                       ),
//                     );
//                   },
//                 ),
//                 const SizedBox(width: 12),
//                 _dashboardCard(
//                   context,
//                   title: 'Map of Vendors',
//                   icon: Icons.map,
//                   onTap: () {
//                     // Placeholder
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(content: Text('Map feature coming soon')),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _dashboardCard(
//     BuildContext context, {
//     required String title,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(16),
//         child: Card(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           color: Colors.deepPurple[100],
//           child: Padding(
//             padding: const EdgeInsets.all(24),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(icon, size: 40, color: Colors.deepPurple),
//                 const SizedBox(height: 8),
//                 Text(
//                   title,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(fontWeight: FontWeight.bold),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'vendor_product_list_screen.dart';
import 'vendor_registration_screen.dart';
import 'vendor_map_screen.dart';

class VendorDashboardScreen extends StatelessWidget {
  final int vendorIndex;
  const VendorDashboardScreen({super.key, required this.vendorIndex});

  @override
  Widget build(BuildContext context) {
    final vendor = vendors[vendorIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vendor Dashboard'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'Welcome, ${vendor['name']}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              VendorProductListScreen(vendorIndex: vendorIndex),
                        ),
                      );
                    },
                    child: const Text('Products'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const VendorMapScreen(),
                        ),
                      );
                    },
                    child: const Text('Map (Not Implemented)'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
