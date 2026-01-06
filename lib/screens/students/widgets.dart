// import 'package:flutter/material.dart';

// Widget dashboardCard({
//   required String title,
//   required IconData icon,
//   required VoidCallback onTap,
// }) {
//   return Expanded(
//     child: InkWell(
//       onTap: onTap,
//       child: Card(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 22),
//           child: Column(
//             children: [
//               Icon(icon, size: 32),
//               const SizedBox(height: 10),
//               Text(
//                 title,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }

import 'package:flutter/material.dart';

Widget dashboardCard({
  required String title,
  required IconData icon,
  required VoidCallback onTap,
}) {
  return Expanded(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 32),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
