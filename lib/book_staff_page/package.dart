import 'package:flutter/material.dart';

class PackagePage extends StatelessWidget {
  const PackagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F6FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
          const Text(
          "✨ Subscription Details ✨",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
          const SizedBox(height: 8),
          const Text(
            "Unlock premium features with the perfect plan for you!",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _packageCard(
                    context,
                    title: "DIAMOND PACKAGE",
                    duration: "365 Days",
                    postings: "Total job posting: 10",
                    features: [
                      "Unlimited responses",
                      "Unlimited edits",
                      "24/7 Customer Support",
                      "100% Secure",
                      "Premium Badge",
                    ],
                    price: "₹2499 / 365 days",
                    gradientColors: [Colors.pink.shade400, Colors.pink.shade600],
                  ),
                  const SizedBox(height: 20),
                  _packageCard(
                    context,
                    title: "SILVER PACKAGE",
                    duration: "180 Days",
                    postings: "Total job posting: 5",
                    features: [
                      "Limited responses",
                      "Unlimited edits",
                      "Customer Support",
                      "100% Secure",
                    ],
                    price: "₹1499 / 180 days",
                    gradientColors: [Colors.blue.shade400, Colors.blue.shade600],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _packageCard(
      BuildContext context, {
        required String title,
        required String duration,
        required String postings,
        required List<String> features,
        required String price,
        required List<Color> gradientColors,
      }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: gradientColors.last.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            duration,
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            postings,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 12),
          ...features.map(
                (f) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, size: 16, color: Colors.white),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      f,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("More details coming soon!")),
                );
              },
              child: const Text(
                "View More",
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            price,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Handle buy now action here
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                "BUY NOW",
                style: TextStyle(
                  color: gradientColors.last,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
