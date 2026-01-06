import 'package:flutter/material.dart';
import 'widgets/booking_card.dart';

class FlightBookingScreen extends StatelessWidget {
  const FlightBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flight Booking'),
        backgroundColor: Colors.indigo,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          BookingCard(
            title: 'Google Flights',
            subtitle: 'Best price comparison',
            icon: Icons.flight_takeoff,
            color: Colors.blueGrey,
            url: 'https://www.google.com/flights',
          ),
          SizedBox(height: 16),
          BookingCard(
            title: 'Skyscanner',
            subtitle: 'International & flexible dates',
            icon: Icons.public,
            color: Colors.deepPurple,
            url: 'https://www.skyscanner.com',
          ),
          SizedBox(height: 16),
          BookingCard(
            title: 'MakeMyTrip',
            subtitle: 'Popular in India',
            icon: Icons.airplane_ticket,
            color: Colors.orange,
            url: 'https://www.makemytrip.com/flights',
          ),
          SizedBox(height: 16),
          BookingCard(
            title: 'Airline Websites',
            subtitle: 'Direct booking from airlines',
            icon: Icons.flight,
            color: Colors.green,
            url: 'https://www.goindigo.in',
          ),
          SizedBox(height: 24),
          Text(
            '✈️ Prices & availability are controlled by airlines and partners.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
