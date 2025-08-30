import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Privacy Policy',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'Hotelwala respects your privacy. This policy explains how we collect, use, and safeguard your information.\n\n'
                    '1. We collect personal information to provide better services.\n'
                    '2. We do not share your data with third parties without your consent.\n'
                    '3. Your information is protected using industry-standard security measures.\n'
                    '4. You can contact us anytime to update or delete your data.\n\n'
                    'For detailed information, please visit our website.',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
