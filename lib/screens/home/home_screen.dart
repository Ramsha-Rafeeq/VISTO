// import 'package:flutter/material.dart';
// import '../multilanguage/multilanguage_screen.dart';
// import '../students/student_entry_screen.dart';

// // 🔹 Pass username from LoginScreen
// class HomeScreen extends StatefulWidget {
//   final String userName;

//   const HomeScreen({super.key, required this.userName});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   String selectedCity = '';

//   final TextEditingController searchController = TextEditingController();
//   List<String> suggestions = [];

//   final List<String> services = [
//     'City-wise Price Directory',
//     'Real-time Price Verification',
//     'AI Chatbot',
//     'Scam Alerts',
//     'Maps & Nearby',
//     'Currency Converter',
//     'Emergency Help',
//     'Feedback & Issues',
//     'Multi-language Support',
//     'Verified Tour Guides',
//     'Hotel Booking',
//     'Flight Booking',
//     'Attraction Tickets',
//     'Submit Prices',
//     'Vendor Participation',
//     'Money Exchange',
//   ];

//   final Map<String, String> featuredCities = {
//     'Hyderabad': 'assets/images/places/hyderabad.jpg',
//     'Delhi': 'assets/images/places/delhi.jpg',
//     'Jaipur': 'assets/images/places/jaipur.jpg',
//     'Goa': 'assets/images/places/goa.jpg',
//   };

//   final List<Map<String, String>> hyderabadPlaces = [
//     // 🏰 Historical & Heritage
//     {
//       'name': 'Charminar',
//       'image': 'assets/images/places/hyderabad_places/charminar.jpg',
//     },
//     {
//       'name': 'Golconda Fort',
//       'image': 'assets/images/places/hyderabad_places/golconda.jpg',
//     },
//     {
//       'name': 'Chowmahalla Palace',
//       'image': 'assets/images/places/hyderabad_places/chowmahalla.jpg',
//     },
//     {
//       'name': 'Qutb Shahi Tombs',
//       'image': 'assets/images/places/hyderabad_places/qutb_shahi.jpg',
//     },
//     {
//       'name': 'Mecca Masjid',
//       'image': 'assets/images/places/hyderabad_places/mecca_masjid.jpg',
//     },
//     {
//       'name': 'Paigah Tombs',
//       'image': 'assets/images/places/hyderabad_places/paigah_tombs.jpg',
//     },
//     // 🕌 Religious Places
//     {
//       'name': 'Birla Mandir',
//       'image': 'assets/images/places/hyderabad_places/birla_mandir.jpg',
//     },
//     {
//       'name': 'Jagannath Temple',
//       'image': 'assets/images/places/hyderabad_places/jagannath_temple.jpg',
//     },
//     {
//       'name': 'Chilkur Balaji Temple',
//       'image': 'assets/images/places/hyderabad_places/chilkur_balaji.jpg',
//     },
//     {
//       'name': 'Sanghi Temple',
//       'image': 'assets/images/places/hyderabad_places/sanghi_temple.jpg',
//     },
//     // 🖼 Museums & Culture
//     {
//       'name': 'Salar Jung Museum',
//       'image': 'assets/images/places/hyderabad_places/salar_jung.jpg',
//     },
//     {
//       'name': 'Nizam Museum',
//       'image': 'assets/images/places/hyderabad_places/nizam_museum.jpg',
//     },
//     // 🌳 Parks & Lakes
//     {
//       'name': 'Hussain Sagar',
//       'image': 'assets/images/places/hyderabad_places/hussain_sagar.jpg',
//     },
//     {
//       'name': 'Necklace Road',
//       'image': 'assets/images/places/hyderabad_places/necklace_road.jpg',
//     },
//     {
//       'name': 'Lumbini Park',
//       'image': 'assets/images/places/hyderabad_places/lumbini_park.jpg',
//     },
//     {
//       'name': 'KBR National Park',
//       'image': 'assets/images/places/hyderabad_places/kbr_park.jpg',
//     },
//     {
//       'name': 'Sanjeevaiah Park',
//       'image': 'assets/images/places/hyderabad_places/sanjeevaiah_park.jpg',
//     },
//     {
//       'name': 'Durgam Cheruvu',
//       'image': 'assets/images/places/hyderabad_places/durgam_cheruvu.jpg',
//     },
//     // 🎬 Entertainment & Modern City
//     {
//       'name': 'Ramoji Film City',
//       'image': 'assets/images/places/hyderabad_places/ramoji.jpg',
//     },
//     {
//       'name': 'Inorbit Mall',
//       'image': 'assets/images/places/hyderabad_places/inorbit.jpg',
//     },
//     {
//       'name': 'IKEA Hyderabad',
//       'image': 'assets/images/places/hyderabad_places/ikea.jpg',
//     },
//     {
//       'name': 'Shilparamam',
//       'image': 'assets/images/places/hyderabad_places/shilparamam.jpg',
//     },
//     {
//       'name': 'HITEC City',
//       'image': 'assets/images/places/hyderabad_places/hitec_city.jpg',
//     },
//     // 🍽 Food & Local Vibe
//     {
//       'name': 'Laad Bazaar',
//       'image': 'assets/images/places/hyderabad_places/laad_bazaar.jpg',
//     },
//     {
//       'name': 'Tank Bund',
//       'image': 'assets/images/places/hyderabad_places/tank_bund.jpg',
//     },
//     {
//       'name': 'Nehru Zoological Park',
//       'image': 'assets/images/places/hyderabad_places/zoo.jpg',
//     },
//     {
//       'name': 'Wonderla',
//       'image': 'assets/images/places/hyderabad_places/wonderla.jpg',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FFF6),
//       drawer: const AppDrawer(),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2E7D32),
//         title: const Text('VISTO'),
//         elevation: 0,
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 12),
//             child: Icon(Icons.account_circle, size: 28),
//           ),
//         ],
//       ),
//       floatingActionButton: selectedCity.isNotEmpty
//           ? FloatingActionButton(
//               backgroundColor: const Color(0xFF2E7D32),
//               onPressed: () {},
//               child: const Icon(Icons.smart_toy),
//             )
//           : null,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 🔍 SEARCH BAR
//             TextField(
//               controller: searchController,
//               onChanged: (query) {
//                 setState(() {
//                   suggestions = services
//                       .where(
//                         (s) => s.toLowerCase().contains(query.toLowerCase()),
//                       )
//                       .toList();
//                 });
//               },
//               decoration: InputDecoration(
//                 hintText: 'Search services, prices, places...',
//                 prefixIcon: const Icon(Icons.search),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),
//             if (suggestions.isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: suggestions.length,
//                   itemBuilder: (_, i) => ListTile(title: Text(suggestions[i])),
//                 ),
//               ),
//             ],
//             const SizedBox(height: 24),

//             // 🌆 CITY SELECTION
//             if (selectedCity.isEmpty) ...[
//               const Text(
//                 'Select your city to start exploring',
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               Wrap(
//                 spacing: 12,
//                 runSpacing: 12,
//                 children: featuredCities.entries.map((entry) {
//                   bool isAvailable = entry.key == 'Hyderabad';
//                   return cityButton(
//                     entry.key,
//                     imagePath: entry.value,
//                     isAvailable: isAvailable,
//                   );
//                 }).toList(),
//               ),
//             ] else ...[
//               // 👋 WELCOME
//               Text(
//                 'Welcome, ${widget.userName} 👋',
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF2E7D32),
//                 ),
//               ),
//               const SizedBox(height: 16),

//               // 🏙️ INFO CARD
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
//                   ),
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: const Text(
//                   'Hyderabad, the City of Pearls, blends royal heritage with modern innovation. '
//                   'From the iconic Charminar to global IT hubs and world-famous biryani, '
//                   'the city welcomes students, tourists, and entrepreneurs alike. '
//                   'VISTO helps you explore Hyderabad safely with verified prices, trusted services, '
//                   'and real-time assistance.',
//                   style: TextStyle(color: Colors.white, height: 1.4),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // 💰 ACTION TILES
//               Row(
//                 children: [
//                   _actionTile(Icons.smart_toy, 'AI Chatbot', 'Ask & Explore'),
//                   _actionTile(
//                     Icons.school,
//                     'Students',
//                     'Earn Rewards',
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => StudentEntryScreen()),
//                       );
//                     },
//                   ),

//                   _actionTile(Icons.store, 'Vendors', 'Join VISTO'),
//                 ],
//               ),
//               const SizedBox(height: 24),

//               // 📸 FAMOUS PLACES (GRID)
//               const Text(
//                 'Famous Places in Hyderabad',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               GridView.count(
//                 physics: const NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 crossAxisCount: 5, // 5 columns per row
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 12,
//                 childAspectRatio: 1, // square boxes
//                 children: hyderabadPlaces.map((place) {
//                   return Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                       image: DecorationImage(
//                         image: AssetImage(place['image']!),
//                         fit: BoxFit.cover,
//                         colorFilter: ColorFilter.mode(
//                           Colors.black.withOpacity(0.3),
//                           BlendMode.darken,
//                         ),
//                       ),
//                     ),
//                     alignment: Alignment.center,
//                     child: Text(
//                       place['name']!,
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                         fontSize: 12,
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   // 🔹 ACTION TILE
//   Widget _actionTile(
//     IconData icon,
//     String title,
//     String subtitle, {
//     required VoidCallback onTap,
//   }) {
//     return Expanded(
//       child: InkWell(
//         borderRadius: BorderRadius.circular(12),
//         onTap: onTap,
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
//           ),
//           child: Column(
//             children: [
//               Icon(icon, color: const Color(0xFF2E7D32)),
//               const SizedBox(height: 6),
//               Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//               Text(subtitle, style: const TextStyle(fontSize: 11)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // 🔹 CITY BUTTON
//   Widget cityButton(
//     String city, {
//     required bool isAvailable,
//     required String imagePath,
//   }) {
//     return GestureDetector(
//       onTap: isAvailable ? () => setState(() => selectedCity = city) : null,
//       child: Stack(
//         children: [
//           Container(
//             width: 140,
//             height: 100,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12),
//               image: DecorationImage(
//                 image: AssetImage(imagePath),
//                 fit: BoxFit.cover,
//                 colorFilter: isAvailable
//                     ? null
//                     : ColorFilter.mode(
//                         Colors.black.withOpacity(0.4),
//                         BlendMode.darken,
//                       ),
//               ),
//             ),
//           ),
//           Container(
//             width: 140,
//             height: 100,
//             alignment: Alignment.center,
//             child: isAvailable
//                 ? Text(
//                     city,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       fontSize: 16,
//                     ),
//                   )
//                 : const Icon(Icons.lock, color: Colors.white, size: 32),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class AppDrawer extends StatelessWidget {
//   const AppDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           const DrawerHeader(
//             decoration: BoxDecoration(color: Color(0xFF2E7D32)),
//             child: Text(
//               'VISTO Services',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),

//           _drawerItem(
//             context,
//             Icons.location_city,
//             'City-wise Price Directory',
//           ),
//           _drawerItem(context, Icons.verified, 'Real-time Price Verification'),
//           _drawerItem(context, Icons.smart_toy, 'AI Chatbot'),
//           _drawerItem(context, Icons.warning_amber, 'Scam Alerts'),
//           _drawerItem(context, Icons.map, 'Maps & Nearby'),
//           _drawerItem(context, Icons.currency_exchange, 'Currency Converter'),
//           _drawerItem(context, Icons.emergency, 'Emergency Help'),
//           _drawerItem(context, Icons.feedback, 'Feedback & Issues'),

//           // 🌍 MULTI LANGUAGE SUPPORT (CONNECTED)
//           ListTile(
//             leading: const Icon(Icons.language, color: Color(0xFF2E7D32)),
//             title: const Text('Multi-Language Support'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => MultiLanguageScreen()),
//               );
//             },
//           ),

//           _drawerItem(context, Icons.badge, 'Verified Tour Guides'),
//           _drawerItem(context, Icons.hotel, 'Hotel Booking'),
//           _drawerItem(context, Icons.flight, 'Flight Booking'),
//           _drawerItem(context, Icons.confirmation_number, 'Attraction Tickets'),
//           _drawerItem(
//             context,
//             Icons.receipt_long,
//             'Submit Prices',
//             onTap: () {
//               Navigator.pop(context); // close drawer
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => StudentEntryScreen(),
//                   ),
//                 );
//               },
//             ),

//           _drawerItem(context, Icons.store, 'Vendor Participation'),
//           _drawerItem(context, Icons.account_balance, 'Money Exchange'),
//         ],
//       ),
//     );
//   }

//  Widget _drawerItem(
//   BuildContext context,
//   IconData icon,
//   String title, {
//   VoidCallback? onTap,
// }) {
//   return ListTile(
//     leading: Icon(icon, color: const Color(0xFF2E7D32)),
//     title: Text(title),
//     onTap: () {
//       Navigator.pop(context);
//       if (onTap != null) onTap();
//     },
//   );
// }

//

// import 'package:flutter/material.dart';
// import '../multilanguage/multilanguage_screen.dart';
// import '../students/student_entry_screen.dart';
// import '../city_directory/city_explore_screen.dart';
// import 'guide_image_screen.dart';
// import '../bookings/hotel_booking_screen.dart';
// import '../bookings/flight_booking_screen.dart';
// import '../services/emergency/emergency_help_screen.dart';
// import '../services/feedback/feedback_form.dart';
// import '../services/issues/issue_form.dart';
// import '../services/services_screen.dart';
// import '../vendor_participation/vendor_registration_screen.dart';
// import '../vendor_participation/vendor_product_list_screen.dart';
// import '../vendor_participation/vendor_dashboard_screen.dart';
// import '../vendor_participation/vendor_map_screen.dart';

// /// 🔹 Pass username from LoginScreen
// class HomeScreen extends StatefulWidget {
//   final String userName;

//   const HomeScreen({super.key, required this.userName});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   String selectedCity = '';

//   final TextEditingController searchController = TextEditingController();
//   List<String> suggestions = [];

//   final List<String> services = [
//     'City-wise Price Directory',
//     'AI Chatbot',
//     'Maps & Nearby',
//     'Currency Converter',
//     'Emergency Help',
//     'Feedback & Issues',
//     'Multi-language Support',
//     'Verified Tour Guides',
//     'Hotel Booking',
//     'Flight Booking',
//     'Submit Prices',
//     'Vendor Participation',
//     'Money Exchange',
//   ];

//   final Map<String, String> featuredCities = {
//     'Hyderabad': 'assets/images/places/hyderabad.jpg',
//     'Delhi': 'assets/images/places/delhi.jpg',
//     'Jaipur': 'assets/images/places/jaipur.jpg',
//     'Goa': 'assets/images/places/goa.jpg',
//   };

//   final List<Map<String, String>> hyderabadPlaces = [
//     {
//       'name': 'Charminar',
//       'image': 'assets/images/places/hyderabad_places/charminar.jpg',
//       'guide': 'assets/images/guides/charminar_guide.jpg',
//     },
//     {
//       'name': 'Golconda Fort',
//       'image': 'assets/images/places/hyderabad_places/golconda.jpg',
//       'guide': 'assets/images/guides/golconda_guide.jpg',
//     },
//     {
//       'name': 'Chowmahalla Palace',
//       'image': 'assets/images/places/hyderabad_places/chowmahalla.jpg',
//       'guide': 'assets/images/guides/chowmahalla_guide.jpg',
//     },
//     {
//       'name': 'Qutb Shahi Tombs',
//       'image': 'assets/images/places/hyderabad_places/qutb_shahi.jpg',
//       'guide': 'assets/images/guides/qutub_guide.jpg',
//     },
//     {
//       'name': 'Mecca Masjid',
//       'image': 'assets/images/places/hyderabad_places/mecca_masjid.jpg',
//       'guide': 'assets/images/guides/mecca_masjid_guide.jpg',
//     },
//     {
//       'name': 'Paigah Tombs',
//       'image': 'assets/images/places/hyderabad_places/paigah_tombs.jpg',
//     },
//     {
//       'name': 'Birla Mandir',
//       'image': 'assets/images/places/hyderabad_places/birla_mandir.jpg',
//       'guide': 'assets/images/guides/birla_guide.jpg',
//     },
//     {
//       'name': 'Jagannath Temple',
//       'image': 'assets/images/places/hyderabad_places/jagannath_temple.jpg',
//       'guide': 'assets/images/guides/jagannath_guide.jpg',
//     },
//     {
//       'name': 'Chilkur Balaji Temple',
//       'image': 'assets/images/places/hyderabad_places/chilkur_balaji.jpg',
//       'guide': 'assets/images/guides/chilkur_guide.jpg',
//     },
//     {
//       'name': 'Sanghi Temple',
//       'image': 'assets/images/places/hyderabad_places/sanghi_temple.jpg',
//       'guide': 'assets/images/guides/sanghi_guide.jpg',
//     },
//     {
//       'name': 'Salar Jung Museum',
//       'image': 'assets/images/places/hyderabad_places/salar_jung.jpg',
//       'guide': 'assets/images/guides/salar_jung_guide.jpg',
//     },
//     {
//       'name': 'Nizam Museum',
//       'image': 'assets/images/places/hyderabad_places/nizam_museum.jpg',
//       'guide': 'assets/images/guides/nizam_guide.jpg',
//     },
//     {
//       'name': 'Hussain Sagar',
//       'image': 'assets/images/places/hyderabad_places/hussain_sagar.jpg',
//       'guide': 'assets/images/guides/hussain_guide.jpg',
//     },
//     {
//       'name': 'Necklace Road',
//       'image': 'assets/images/places/hyderabad_places/necklace_road.jpg',
//       'guide': 'assets/images/guides/necklace_guide.jpg',
//     },
//     {
//       'name': 'Lumbini Park',
//       'image': 'assets/images/places/hyderabad_places/lumbini_park.jpg',
//       'guide': 'assets/images/guides/lumbini_guide.jpg',
//     },
//     {
//       'name': 'KBR National Park',
//       'image': 'assets/images/places/hyderabad_places/kbr_park.jpg',
//       'guide': 'assets/images/guides/kbr_guide.jpg',
//     },
//     {
//       'name': 'Sanjeevaiah Park',
//       'image': 'assets/images/places/hyderabad_places/sanjeevaiah_park.jpg',
//       'guide': 'assets/images/guides/sanjeevaiah_guide.jpg',
//     },
//     {
//       'name': 'Durgam Cheruvu',
//       'image': 'assets/images/places/hyderabad_places/durgam_cheruvu.jpg',
//     },
//     {
//       'name': 'Ramoji Film City',
//       'image': 'assets/images/places/hyderabad_places/ramoji.jpg',
//       'guide': 'assets/images/guides/ramoji_guide.jpg',
//     },
//     {
//       'name': 'Inorbit Mall',
//       'image': 'assets/images/places/hyderabad_places/inorbit.jpg',
//       'guide': 'assets/images/guides/inorbit_guide.jpg',
//     },
//     {
//       'name': 'IKEA Hyderabad',
//       'image': 'assets/images/places/hyderabad_places/ikea.jpg',
//       'guide': 'assets/images/guides/ikea_guide.jpg',
//     },
//     {
//       'name': 'Shilparamam',
//       'image': 'assets/images/places/hyderabad_places/shilparamam.jpg',
//       'guide': 'assets/images/guides/shilparamam_guide.jpg',
//     },
//     {
//       'name': 'HITEC City',
//       'image': 'assets/images/places/hyderabad_places/hitec_city.jpg',
//       'guide': 'assets/images/guides/hitec_guide.jpg',
//     },
//     {
//       'name': 'Laad Bazaar',
//       'image': 'assets/images/places/hyderabad_places/laad_bazaar.jpg',
//       'guide': 'assets/images/guides/ladbazar.jpg',
//     },
//     {
//       'name': 'Tank Bund',
//       'image': 'assets/images/places/hyderabad_places/tank_bund.jpg',
//       'guide': 'assets/images/guides/tankbund_guide.jpg',
//     },
//     {
//       'name': 'Nehru Zoological Park',
//       'image': 'assets/images/places/hyderabad_places/zoo.jpg',
//       'guide': 'assets/images/guides/zoo_guide.jpg',
//     },
//     {
//       'name': 'Wonderla',
//       'image': 'assets/images/places/hyderabad_places/wonderla.jpg',
//       'guide': 'assets/images/guides/wonderla_guide.jpg',
//     },
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FFF6),
//       drawer: AppDrawer(selectedCity: selectedCity),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF2E7D32),
//         title: const Text('VISTO'),
//         actions: const [
//           Padding(
//             padding: EdgeInsets.only(right: 12),
//             child: Icon(Icons.account_circle, size: 28),
//           ),
//         ],
//       ),
//       floatingActionButton: selectedCity.isNotEmpty
//           ? FloatingActionButton(
//               backgroundColor: const Color(0xFF2E7D32),
//               child: const Icon(Icons.location_city),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => CityExploreScreen(cityName: selectedCity),
//                   ),
//                 );
//               },
//             )
//           : null,
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// 🔍 SEARCH
//             TextField(
//               controller: searchController,
//               onChanged: (query) {
//                 setState(() {
//                   suggestions = services
//                       .where(
//                         (s) => s.toLowerCase().contains(query.toLowerCase()),
//                       )
//                       .toList();
//                 });
//               },
//               decoration: InputDecoration(
//                 hintText: 'Search services, prices, places...',
//                 prefixIcon: const Icon(Icons.search),
//                 filled: true,
//                 fillColor: Colors.white,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(14),
//                   borderSide: BorderSide.none,
//                 ),
//               ),
//             ),

//             if (suggestions.isNotEmpty) ...[
//               const SizedBox(height: 8),
//               Container(
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: ListView.builder(
//                   shrinkWrap: true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: suggestions.length,
//                   itemBuilder: (_, i) => ListTile(
//                     title: Text(suggestions[i]),
//                     onTap: () {
//                       if (suggestions[i] == 'City-wise Price Directory') {
//                         if (selectedCity.isEmpty) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text('Please select a city first'),
//                             ),
//                           );
//                         } else {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) =>
//                                   CityExploreScreen(cityName: selectedCity),
//                             ),
//                           );
//                         }
//                       }
//                     },
//                   ),
//                 ),
//               ),
//             ],

//             const SizedBox(height: 24),

//             /// 🌆 CITY SELECTION
//             if (selectedCity.isEmpty) ...[
//               const Text(
//                 'Select your city to start exploring',
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),
//               SizedBox(
//                 height: 120,
//                 child: ListView(
//                   scrollDirection: Axis.horizontal,
//                   children: featuredCities.entries.map((entry) {
//                     bool isAvailable = entry.key == 'Hyderabad';
//                     return Padding(
//                       padding: const EdgeInsets.only(right: 12),
//                       child: cityButton(entry.key, entry.value, isAvailable),
//                     );
//                   }).toList(),
//                 ),
//               ),
//             ] else ...[
//               /// 👋 WELCOME
//               Text(
//                 'Welcome, ${widget.userName} 👋',
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                   color: Color(0xFF2E7D32),
//                 ),
//               ),
//               const SizedBox(height: 16),

//               /// INFO CARD
//               Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
//                   ),
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: const Text(
//                   'Hyderabad, the City of Pearls, blends royal heritage with modern innovation. '
//                   'From the iconic Charminar to global IT hubs and world-famous biryani, '
//                   'the city welcomes students, tourists, and entrepreneurs alike. '
//                   'VISTO helps you explore Hyderabad safely with verified prices, trusted services, '
//                   'and real-time assistance.',
//                   style: TextStyle(color: Colors.white, height: 1.4),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               /// 🔘 ACTION TILES
//               Row(
//                 children: [
//                   _actionTile(
//                     Icons.smart_toy,
//                     'AI Chatbot',
//                     'Ask & Explore',
//                     onTap: () {},
//                   ),
//                   _actionTile(
//                     Icons.school,
//                     'Students',
//                     'Earn Rewards',
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => StudentEntryScreen()),
//                       );
//                     },
//                   ),
//                   _actionTile(
//                     Icons.store,
//                     'Vendors',
//                     'Join VISTO',
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => const VendorRegistrationScreen(),
//                         ),
//                       );
//                     },
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 24),

//               const Text(
//                 'Famous Places in Hyderabad',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 12),

//               /// 🏛️ PLACES GRID
//               GridView.count(
//                 physics: const NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 crossAxisCount: 5,
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 12,
//                 childAspectRatio: 1,
//                 children: hyderabadPlaces.map((place) {
//                   return GestureDetector(
//                     onTap: place['guide'] == null
//                         ? null
//                         : () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => GuideImageScreen(
//                                   guideImagePath: place['guide']!,
//                                   placeName: place['name']!,
//                                 ),
//                               ),
//                             );
//                           },
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         image: DecorationImage(
//                           image: AssetImage(place['image']!),
//                           fit: BoxFit.cover,
//                           colorFilter: ColorFilter.mode(
//                             Colors.black.withOpacity(0.3),
//                             BlendMode.darken,
//                           ),
//                         ),
//                       ),
//                       alignment: Alignment.center,
//                       child: Text(
//                         place['name']!,
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 12,
//                         ),
//                       ),
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔘 ACTION TILE
//   Widget _actionTile(
//     IconData icon,
//     String title,
//     String subtitle, {
//     required VoidCallback onTap,
//   }) {
//     return Expanded(
//       child: InkWell(
//         borderRadius: BorderRadius.circular(12),
//         onTap: onTap,
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 4),
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
//           ),
//           child: Column(
//             children: [
//               Icon(icon, color: const Color(0xFF2E7D32)),
//               const SizedBox(height: 6),
//               Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
//               Text(subtitle, style: const TextStyle(fontSize: 11)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   /// 🌆 CITY BUTTON
//   Widget cityButton(String city, String imagePath, bool isAvailable) {
//     return GestureDetector(
//       onTap: isAvailable ? () => setState(() => selectedCity = city) : null,
//       child: Container(
//         width: 140,
//         height: 100,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(12),
//           image: DecorationImage(
//             image: AssetImage(imagePath),
//             fit: BoxFit.cover,
//             colorFilter: isAvailable
//                 ? null
//                 : ColorFilter.mode(
//                     Colors.black.withOpacity(0.4),
//                     BlendMode.darken,
//                   ),
//           ),
//         ),
//         alignment: Alignment.center,
//         child: isAvailable
//             ? Text(
//                 city,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               )
//             : const Icon(Icons.lock, color: Colors.white),
//       ),
//     );
//   }
// }

// /// 📝 APP DRAWER
// class AppDrawer extends StatelessWidget {
//   final String selectedCity;

//   const AppDrawer({super.key, required this.selectedCity});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           const DrawerHeader(
//             decoration: BoxDecoration(color: Color(0xFF2E7D32)),
//             child: Text(
//               'VISTO Services',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           _drawerItem(
//             context,
//             Icons.location_city,
//             'City-wise Price Directory',
//             onTap: () {
//               if (selectedCity.isEmpty) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Please select a city first')),
//                 );
//                 return;
//               }
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => CityExploreScreen(cityName: selectedCity),
//                 ),
//               );
//             },
//           ),
//           _drawerItem(context, Icons.smart_toy, 'AI Chatbot'),
//           _drawerItem(context, Icons.map, 'Maps & Nearby'),
//           _drawerItem(context, Icons.currency_exchange, 'Currency Converter'),

//           _drawerItem(
//             context,
//             Icons.emergency,
//             'Emergency Help',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => EmergencyHelpScreen(
//                     userId: widget.userName,
//                   ), // ✅ pass userName or userId
//                 ),
//               );
//             },
//           ),
//           _drawerItem(
//             context,
//             Icons.feedback,
//             'Feedback & Issues',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => const ServicesScreen()),
//               );
//             },
//           ),
//           _drawerItem(
//             context,
//             Icons.language,
//             'Multi-Language Support',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => MultiLanguageScreen()),
//               );
//             },
//           ),
//           _drawerItem(
//             context,
//             Icons.hotel,
//             'Hotel Booking',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => HotelBookingScreen()),
//               );
//             },
//           ),
//           _drawerItem(
//             context,
//             Icons.flight,
//             'Flight Booking',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (_) => FlightBookingScreen()),
//               );
//             },
//           ),
//           _drawerItem(context, Icons.receipt_long, 'Submit Prices'),
//           _drawerItem(
//             context,
//             Icons.badge,
//             'Vendor Participation',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => const VendorRegistrationScreen(),
//                 ),
//               );
//             },
//           ),
//           _drawerItem(context, Icons.badge, 'Money Exchange'),
//         ],
//       ),
//     );
//   }

//   /// 🔘 DRAWER ITEM
//   Widget _drawerItem(
//     BuildContext context,
//     IconData icon,
//     String title, {
//     VoidCallback? onTap,
//   }) {
//     return ListTile(
//       leading: Icon(icon, color: const Color(0xFF2E7D32)),
//       title: Text(title),
//       onTap: onTap,
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../multilanguage/multilanguage_screen.dart';
import '../students/student_entry_screen.dart';
import '../city_directory/city_explore_screen.dart';
import 'guide_image_screen.dart';
import '../bookings/hotel_booking_screen.dart';
import '../bookings/flight_booking_screen.dart';
import '../services/emergency/emergency_help_screen.dart';
import '../services/feedback/feedback_form.dart';
import '../services/issues/issue_form.dart';
import '../services/services_screen.dart';
import '../vendor_participation/vendor_registration_screen.dart';
import '../vendor_participation/vendor_product_list_screen.dart';
import '../vendor_participation/vendor_dashboard_screen.dart';
import '../vendor_participation/vendor_map_screen.dart';

/// 🔹 Pass username from LoginScreen
class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCity = '';

  final TextEditingController searchController = TextEditingController();
  List<String> suggestions = [];

  final List<String> services = [
    'City-wise Price Directory',
    'AI Chatbot',
    'Maps & Nearby',
    'Currency Converter',
    'Emergency Help',
    'Feedback & Issues',
    'Multi-language Support',
    'Verified Tour Guides',
    'Hotel Booking',
    'Flight Booking',
    'Submit Prices',
    'Vendor Participation',
    'Money Exchange',
  ];

  final Map<String, String> featuredCities = {
    'Hyderabad': 'assets/images/places/hyderabad.jpg',
    'Delhi': 'assets/images/places/delhi.jpg',
    'Jaipur': 'assets/images/places/jaipur.jpg',
    'Goa': 'assets/images/places/goa.jpg',
  };

  final List<Map<String, String>> hyderabadPlaces = [
    {
      'name': 'Charminar',
      'image': 'assets/images/places/hyderabad_places/charminar.jpg',
      'guide': 'assets/images/guides/charminar_guide.jpg',
    },
    {
      'name': 'Golconda Fort',
      'image': 'assets/images/places/hyderabad_places/golconda.jpg',
      'guide': 'assets/images/guides/golconda_guide.jpg',
    },
    {
      'name': 'Chowmahalla Palace',
      'image': 'assets/images/places/hyderabad_places/chowmahalla.jpg',
      'guide': 'assets/images/guides/chowmahalla_guide.jpg',
    },
    {
      'name': 'Qutb Shahi Tombs',
      'image': 'assets/images/places/hyderabad_places/qutb_shahi.jpg',
      'guide': 'assets/images/guides/qutub_guide.jpg',
    },
    {
      'name': 'Mecca Masjid',
      'image': 'assets/images/places/hyderabad_places/mecca_masjid.jpg',
      'guide': 'assets/images/guides/mecca_masjid_guide.jpg',
    },
    {
      'name': 'Paigah Tombs',
      'image': 'assets/images/places/hyderabad_places/paigah_tombs.jpg',
    },
    {
      'name': 'Birla Mandir',
      'image': 'assets/images/places/hyderabad_places/birla_mandir.jpg',
      'guide': 'assets/images/guides/birla_guide.jpg',
    },
    {
      'name': 'Jagannath Temple',
      'image': 'assets/images/places/hyderabad_places/jagannath_temple.jpg',
      'guide': 'assets/images/guides/jagannath_guide.jpg',
    },
    {
      'name': 'Chilkur Balaji Temple',
      'image': 'assets/images/places/hyderabad_places/chilkur_balaji.jpg',
      'guide': 'assets/images/guides/chilkur_guide.jpg',
    },
    {
      'name': 'Sanghi Temple',
      'image': 'assets/images/places/hyderabad_places/sanghi_temple.jpg',
      'guide': 'assets/images/guides/sanghi_guide.jpg',
    },
    {
      'name': 'Salar Jung Museum',
      'image': 'assets/images/places/hyderabad_places/salar_jung.jpg',
      'guide': 'assets/images/guides/salar_jung_guide.jpg',
    },
    {
      'name': 'Nizam Museum',
      'image': 'assets/images/places/hyderabad_places/nizam_museum.jpg',
      'guide': 'assets/images/guides/nizam_guide.jpg',
    },
    {
      'name': 'Hussain Sagar',
      'image': 'assets/images/places/hyderabad_places/hussain_sagar.jpg',
      'guide': 'assets/images/guides/hussain_guide.jpg',
    },
    {
      'name': 'Necklace Road',
      'image': 'assets/images/places/hyderabad_places/necklace_road.jpg',
      'guide': 'assets/images/guides/necklace_guide.jpg',
    },
    {
      'name': 'Lumbini Park',
      'image': 'assets/images/places/hyderabad_places/lumbini_park.jpg',
      'guide': 'assets/images/guides/lumbini_guide.jpg',
    },
    {
      'name': 'KBR National Park',
      'image': 'assets/images/places/hyderabad_places/kbr_park.jpg',
      'guide': 'assets/images/guides/kbr_guide.jpg',
    },
    {
      'name': 'Sanjeevaiah Park',
      'image': 'assets/images/places/hyderabad_places/sanjeevaiah_park.jpg',
      'guide': 'assets/images/guides/sanjeevaiah_guide.jpg',
    },
    {
      'name': 'Durgam Cheruvu',
      'image': 'assets/images/places/hyderabad_places/durgam_cheruvu.jpg',
    },
    {
      'name': 'Ramoji Film City',
      'image': 'assets/images/places/hyderabad_places/ramoji.jpg',
      'guide': 'assets/images/guides/ramoji_guide.jpg',
    },
    {
      'name': 'Inorbit Mall',
      'image': 'assets/images/places/hyderabad_places/inorbit.jpg',
      'guide': 'assets/images/guides/inorbit_guide.jpg',
    },
    {
      'name': 'IKEA Hyderabad',
      'image': 'assets/images/places/hyderabad_places/ikea.jpg',
      'guide': 'assets/images/guides/ikea_guide.jpg',
    },
    {
      'name': 'Shilparamam',
      'image': 'assets/images/places/hyderabad_places/shilparamam.jpg',
      'guide': 'assets/images/guides/shilparamam_guide.jpg',
    },
    {
      'name': 'HITEC City',
      'image': 'assets/images/places/hyderabad_places/hitec_city.jpg',
      'guide': 'assets/images/guides/hitec_guide.jpg',
    },
    {
      'name': 'Laad Bazaar',
      'image': 'assets/images/places/hyderabad_places/laad_bazaar.jpg',
      'guide': 'assets/images/guides/ladbazar.jpg',
    },
    {
      'name': 'Tank Bund',
      'image': 'assets/images/places/hyderabad_places/tank_bund.jpg',
      'guide': 'assets/images/guides/tankbund_guide.jpg',
    },
    {
      'name': 'Nehru Zoological Park',
      'image': 'assets/images/places/hyderabad_places/zoo.jpg',
      'guide': 'assets/images/guides/zoo_guide.jpg',
    },
    {
      'name': 'Wonderla',
      'image': 'assets/images/places/hyderabad_places/wonderla.jpg',
      'guide': 'assets/images/guides/wonderla_guide.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FFF6),
      drawer: AppDrawer(
        selectedCity: selectedCity,
        userName: widget.userName, // ✅ pass userName here
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        title: const Text('VISTO'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.account_circle, size: 28),
          ),
        ],
      ),
      floatingActionButton: selectedCity.isNotEmpty
          ? FloatingActionButton(
              backgroundColor: const Color(0xFF2E7D32),
              child: const Icon(Icons.location_city),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CityExploreScreen(cityName: selectedCity),
                  ),
                );
              },
            )
          : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔍 SEARCH
            TextField(
              controller: searchController,
              onChanged: (query) {
                setState(() {
                  suggestions = services
                      .where(
                        (s) => s.toLowerCase().contains(query.toLowerCase()),
                      )
                      .toList();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search services, prices, places...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            if (suggestions.isNotEmpty) ...[
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: suggestions.length,
                  itemBuilder: (_, i) => ListTile(
                    title: Text(suggestions[i]),
                    onTap: () {
                      if (suggestions[i] == 'City-wise Price Directory') {
                        if (selectedCity.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Please select a city first'),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  CityExploreScreen(cityName: selectedCity),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ),
              ),
            ],

            const SizedBox(height: 24),

            /// 🌆 CITY SELECTION
            if (selectedCity.isEmpty) ...[
              const Text(
                'Select your city to start exploring',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: featuredCities.entries.map((entry) {
                    bool isAvailable = entry.key == 'Hyderabad';
                    return Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: cityButton(entry.key, entry.value, isAvailable),
                    );
                  }).toList(),
                ),
              ),
            ] else ...[
              /// 👋 WELCOME
              Text(
                'Welcome, ${widget.userName} 👋',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 16),

              /// INFO CARD
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Hyderabad, the City of Pearls, blends royal heritage with modern innovation. '
                  'From the iconic Charminar to global IT hubs and world-famous biryani, '
                  'the city welcomes students, tourists, and entrepreneurs alike. '
                  'VISTO helps you explore Hyderabad safely with verified prices, trusted services, '
                  'and real-time assistance.',
                  style: TextStyle(color: Colors.white, height: 1.4),
                ),
              ),

              const SizedBox(height: 20),

              /// 🔘 ACTION TILES
              Row(
                children: [
                  _actionTile(
                    Icons.smart_toy,
                    'AI Chatbot',
                    'Ask & Explore',
                    onTap: () {},
                  ),
                  _actionTile(
                    Icons.school,
                    'Students',
                    'Earn Rewards',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => StudentEntryScreen()),
                      );
                    },
                  ),
                  _actionTile(
                    Icons.store,
                    'Vendors',
                    'Join VISTO',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const VendorRegistrationScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Famous Places in Hyderabad',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              /// 🏛️ PLACES GRID
              GridView.count(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                crossAxisCount: 5,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
                children: hyderabadPlaces.map((place) {
                  return GestureDetector(
                    onTap: place['guide'] == null
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => GuideImageScreen(
                                  guideImagePath: place['guide']!,
                                  placeName: place['name']!,
                                ),
                              ),
                            );
                          },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: AssetImage(place['image']!),
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.3),
                            BlendMode.darken,
                          ),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        place['name']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// 🔘 ACTION TILE
  Widget _actionTile(
    IconData icon,
    String title,
    String subtitle, {
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
          ),
          child: Column(
            children: [
              Icon(icon, color: const Color(0xFF2E7D32)),
              const SizedBox(height: 6),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(subtitle, style: const TextStyle(fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  /// 🌆 CITY BUTTON
  Widget cityButton(String city, String imagePath, bool isAvailable) {
    return GestureDetector(
      onTap: isAvailable ? () => setState(() => selectedCity = city) : null,
      child: Container(
        width: 140,
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
            colorFilter: isAvailable
                ? null
                : ColorFilter.mode(
                    Colors.black.withOpacity(0.4),
                    BlendMode.darken,
                  ),
          ),
        ),
        alignment: Alignment.center,
        child: isAvailable
            ? Text(
                city,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              )
            : const Icon(Icons.lock, color: Colors.white),
      ),
    );
  }
}

/// 📝 APP DRAWER
class AppDrawer extends StatelessWidget {
  final String selectedCity;
  final String userName; // ✅ added this

  const AppDrawer({
    super.key,
    required this.selectedCity,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xFF2E7D32)),
            child: Text(
              'VISTO Services',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          _drawerItem(
            context,
            Icons.location_city,
            'City-wise Price Directory',
            onTap: () {
              if (selectedCity.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select a city first')),
                );
                return;
              }
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CityExploreScreen(cityName: selectedCity),
                ),
              );
            },
          ),
          _drawerItem(context, Icons.smart_toy, 'AI Chatbot'),
          _drawerItem(context, Icons.map, 'Maps & Nearby'),
          _drawerItem(context, Icons.currency_exchange, 'Currency Converter'),

          _drawerItem(
            context,
            Icons.emergency,
            'Emergency Help',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EmergencyHelpScreen(
                    userId: userName, // ✅ use userName passed here
                  ),
                ),
              );
            },
          ),
          _drawerItem(
            context,
            Icons.feedback,
            'Feedback & Issues',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ServicesScreen(
                    userId: userName,
                  ), // ✅ pass userName as userId
                ),
              );
            },
          ),

          _drawerItem(
            context,
            Icons.language,
            'Multi-Language Support',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MultiLanguageScreen()),
              );
            },
          ),
          _drawerItem(
            context,
            Icons.hotel,
            'Hotel Booking',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => HotelBookingScreen()),
              );
            },
          ),
          _drawerItem(
            context,
            Icons.flight,
            'Flight Booking',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FlightBookingScreen()),
              );
            },
          ),
          _drawerItem(context, Icons.receipt_long, 'Submit Prices'),
          _drawerItem(
            context,
            Icons.badge,
            'Vendor Participation',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => VendorRegistrationScreen()),
              );
            },
          ),
          _drawerItem(context, Icons.badge, 'Money Exchange'),
        ],
      ),
    );
  }

  /// 🔘 DRAWER ITEM
  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String title, {
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF2E7D32)),
      title: Text(title),
      onTap: onTap,
    );
  }
}
