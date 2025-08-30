import 'package:flutter/material.dart';

import '../../Registration/staff_register.dart';

class JobVacanciesPage extends StatefulWidget {
  const JobVacanciesPage({super.key});

  @override
  State<JobVacanciesPage> createState() => _JobVacanciesPageState();
}

class _JobVacanciesPageState extends State<JobVacanciesPage> {
  final List<Map<String, String>> _allJobs = [
    {
      "hotel": "Hotel Fish Point",
      "location": "Pune",
      "contact": "7517291212",
      "category": "Housekeeping",
      "image": "assets/hotelimage1.jpg"
    },
    {
      "hotel": "Hotel Paradise",
      "location": "Mumbai",
      "contact": "9999988888",
      "category": "Chef",
      "image": "assets/hotelimage2.jpg"
    },
    {
      "hotel": "The Grand Resort",
      "location": "Goa",
      "contact": "8888877777",
      "category": "Bell Boy",
      "image": "assets/hotelimage3.jpg"
    },
    {
      "hotel": "Urban Stay",
      "location": "Delhi",
      "contact": "7000088888",
      "category": "Bartender",
      "image": "assets/hotelimage4.jpg"
    },
  ];

  List<Map<String, String>> _filteredJobs = [];

  @override
  void initState() {
    super.initState();
    _filteredJobs = _allJobs;
  }

  void _filterJobs(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredJobs = _allJobs;
      } else {
        _filteredJobs = _allJobs
            .where((job) =>
        job["hotel"]!.toLowerCase().contains(query.toLowerCase()) ||
            job["location"]!
                .toLowerCase()
                .contains(query.toLowerCase()) ||
            job["category"]!
                .toLowerCase()
                .contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Image.asset(
              'assets/hotelwala_logo.png', // adjust path as per your asset folder
              height: 30,
            ),
            const SizedBox(width: 10),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Field
            TextField(
              onChanged: _filterJobs,
              decoration: InputDecoration(
                hintText: 'Search by hotel, location, or category',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Job List
            Expanded(
              child: ListView.builder(
                itemCount: _filteredJobs.length,
                itemBuilder: (context, index) {
                  final job = _filteredJobs[index];
                  return _jobCard(context, job);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _jobCard(BuildContext context, Map<String, String> job) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          backgroundColor: Colors.white,
          builder: (context) => _jobDetailsBottomSheet(context, job),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hotel Image (dynamic now)
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(left: Radius.circular(20)),
              child: Image.asset(
                job['image'] ?? 'assets/hotel_image.png',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            // SizedBox removed to fix overflow
            // Job Info & Rating
            Expanded(
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 8, 12, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job['hotel'] ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      job['location'] ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Category: ${job['category']}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    // Star Rating
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        const Icon(Icons.star, color: Colors.orange, size: 16),
                        const Icon(Icons.star_half, color: Colors.orange, size: 16),
                        const SizedBox(width: 5),
                        const Text(
                          "4.5",
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }



  Widget _jobDetailsBottomSheet(BuildContext context, Map<String, String> job) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Icon(Icons.business, color: Colors.orange),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  job['hotel'] ?? '',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.location_on, color: Colors.orange),
              const SizedBox(width: 10),
              Text(job['location'] ?? ''),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.phone, color: Colors.orange),
              const SizedBox(width: 10),
              Text(job['contact'] ?? ''),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Job Details",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),
          _infoRow("Category", job['category'] ?? ''),
          _infoRow("Hire People", "1"),
          _infoRow("Salary Range", "₹8000 - ₹9000"),
          _infoRow("Duty Hours", "8"),
          _infoRow("No. of Days Off", "1"),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => Dialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.info_outline, color: Colors.orange, size: 48),
                        const SizedBox(height: 12),
                        const Text(
                          "Hold on!",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "You need to register before applying.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Cancel"),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const StaffRegistrationPage()),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text("OK", style: TextStyle(color: Colors.white)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
            icon: const Icon(Icons.login, color: Colors.black),
            label: const Text("Apply Now", style: TextStyle(color: Colors.black)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
            ),
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text("$label: ",
              style: const TextStyle(
                  fontWeight: FontWeight.w500, color: Colors.black87)),
          const SizedBox(width: 5),
          Text(value,
              style: const TextStyle(color: Colors.black54, fontSize: 14)),
        ],
      ),
    );
  }
}
