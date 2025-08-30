import 'package:flutter/material.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Welcome to Hotelwala!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'By using this app, you agree to the following terms and conditions. '
                    'Please read them carefully.\n\n'
                    '1. All bookings are subject to availability.\n'
                    '2. Users must provide accurate information during registration.\n'
                    '3. Hotelwala reserves the right to modify or cancel bookings at any time.\n'
                    '4. Refunds are subject to the hotel\'s refund policy.\n\n'
                    'For any queries, please contact our support team.',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
