import 'package:flutter/material.dart';
import 'widgets/booking_card.dart';

class HotelBookingScreen extends StatelessWidget {
  const HotelBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hotel Booking'),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          BookingCard(
            title: 'Booking.com',
            subtitle: 'Best for international tourists',
            icon: Icons.hotel,
            color: Colors.blue,
            url: 'https://www.booking.com',
          ),
          SizedBox(height: 16),
          BookingCard(
            title: 'MakeMyTrip',
            subtitle: 'Hotels + Flights combo',
            icon: Icons.business,
            color: Colors.orange,
            url: 'https://www.makemytrip.com',
          ),
          SizedBox(height: 16),
          BookingCard(
            title: 'OYO',
            subtitle: 'Budget-friendly stays',
            icon: Icons.bed,
            color: Colors.red,
            url: 'https://www.oyorooms.com',
          ),
          SizedBox(height: 16),
          BookingCard(
            title: 'Airbnb',
            subtitle: 'Long stays & families',
            icon: Icons.home,
            color: Colors.black,
            url: 'https://www.airbnb.com',
          ),
          SizedBox(height: 24),
          Text(
            '🔒 Payments are handled by booking partners.\nVISTO does not charge any booking fee.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
