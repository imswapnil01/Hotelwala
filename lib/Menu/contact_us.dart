import 'package:flutter/material.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Get in Touch',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text('Email: support@hotelwala.com', style: TextStyle(fontSize: 14)),
            SizedBox(height: 8),
            Text('Phone: +91 9876543210', style: TextStyle(fontSize: 14)),
            SizedBox(height: 8),
            Text('Address: 123, Business Park, Mumbai, India', style: TextStyle(fontSize: 14)),
            SizedBox(height: 20),
            Text(
              'We are here to help you 24/7. Reach out to us via email or phone for any assistance!',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
