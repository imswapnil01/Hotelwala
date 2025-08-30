import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hotelwala/screens/staff/profile_staff_page.dart';
import 'package:hotelwala/screens/staff/staffdashboard.dart';
import '../../book_staff_page/package.dart';

class RecommendedJobsPage extends StatelessWidget {
  RecommendedJobsPage({Key? key}) : super(key: key);
  int _selectedIndex = 1;

  final List<Map<String, String>> recommendedJobs = [
    {
      'hotel': 'The Royal Palace',
      'contact': '9876543210',
      'location': 'Mumbai',
      'type': 'Receptionist',
      'experience': '2 years',
      'salary': '₹18,000',
      'stay': 'Yes',
      'hours': '9 AM - 6 PM',
      'image': 'assets/hotelimage2.jpg',
      'date': '2 days ago',
    },
    {
      'hotel': 'Sunrise Hotel',
      'contact': '9123456780',
      'location': 'Goa',
      'type': 'Waiter',
      'experience': '1 year',
      'salary': '₹15,000',
      'stay': 'Yes',
      'hours': '8 AM - 5 PM',
      'image': 'assets/hotelimage3.jpg',
      'date': '4 days ago',
    },
    {
      'hotel': 'Ocean View Resort',
      'contact': '9012345678',
      'location': 'Pune',
      'type': 'Housekeeping',
      'experience': '6 months',
      'salary': '₹12,000',
      'stay': 'No',
      'hours': '10 AM - 7 PM',
      'image': 'assets/hotelimage4.jpg',
      'date': '1 week ago',
    },
    // Add more jobs as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: Image.asset(
          "assets/hotelwala_logo.png",
          height: 35,
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: recommendedJobs.length,
        itemBuilder: (context, index) {
          final job = recommendedJobs[index];
          final isLocked = index >= 2;

          return GestureDetector(
            onTap: () {
              if (isLocked) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PackagePage()),
                );
              } else {
                _showJobDetailSheet(context, job);
              }
            },
            child: Stack(
              children: [
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.asset(
                          job['image']!,
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("${job['hotel']}", style: const TextStyle(color: Colors.black,fontWeight: FontWeight.bold,fontSize: 20 )),
                                Text(
                                  job['date']!,
                                  style: const TextStyle(
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                              ],
                            ),

                            Row(
                              children: [
                                Icon(Icons.pin_drop_outlined, size: 18,),
                                Text(" ${job['location']}", style: const TextStyle(color: Colors.grey,fontWeight: FontWeight.w500, fontSize:16)),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // LEFT SIDE: phone icon + number
                                Row(
                                  children: [
                                    Icon(Icons.phone_android_outlined, color: Colors.grey, size: 18),
                                    const SizedBox(width: 4),
                                    Text(
                                      job['contact']!,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),

                                // RIGHT SIDE: Call + WhatsApp icon buttons
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.call, color: Colors.blue),
                                      onPressed: () {
                                        // Handle Call tap
                                      },
                                    ),
                                    IconButton(
                                      icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.green),
                                      onPressed: () {
                                        // Handle WhatsApp tap
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (isLocked)
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Icon(Icons.lock, color: Colors.white, size: 40),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFFF6700),
        unselectedItemColor: Colors.grey,
        backgroundColor: const Color(0xFFFCEEEE),
        onTap: (index) {
          if (index == 0 ) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const StaffDashboard()),

            );

          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const StaffProfilePage()),
            );
          };
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star_border),
            label: "Recommended",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }

  void _showJobDetailSheet(BuildContext context, Map<String, String> job) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          maxChildSize: 0.95,
          minChildSize: 0.6,
          expand: false,
          builder: (_, controller) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    width: 50,
                    height: 5,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      controller: controller,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Hotel Image
                          // if (job['image'] != null)
                          //   ClipRRect(
                          //     borderRadius: BorderRadius.circular(12),
                          //     child: Image.asset(
                          //       job['image']!,
                          //       height: 200,
                          //       width: double.infinity,
                          //       fit: BoxFit.cover,
                          //     ),
                          //   ),
                          // const SizedBox(height: 20),

                          Row(
                            children: [
                              const Icon(Icons.business, color: Colors.orange),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  job['hotel'] ?? "Hotel Name",
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              const Icon(Icons.location_on, color: Colors.orange),
                              const SizedBox(width: 10),
                              Text(job['location'] ?? "Location"),
                            ],
                          ),
                          const SizedBox(height: 10),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: const [
                                  Icon(Icons.phone_android_outlined, color: Colors.orange),
                                  SizedBox(width: 10),
                                  Text("7517291212"), //

                                ],
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.call, color: Colors.blue),
                                    onPressed: () {
                                      // Handle Call tap
                                    },
                                  ),
                                  IconButton(
                                    icon: const FaIcon(FontAwesomeIcons.whatsapp, color: Colors.green),
                                    onPressed: () {
                                      // Handle WhatsApp tap
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Divider(),

                          const Text(
                            "Job Details",
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 10),

                          _detailRow("Category", job['type'] ?? ""),
                          _detailRow("Hire People", job['vacancy'] ?? ""),
                          _detailRow("Salary Range", job['salary'] ?? ""),
                          _detailRow("Duty Hours", job['hours'] ?? ""),
                          _detailRow("Experience Required", job['experience'] ?? ""),
                          _detailRow("Food & Stay", job['stay'] ?? ""),
                          const SizedBox(height: 10),

                          if (job['description'] != null) ...[
                            const Text(
                              "Description",
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 5),
                            Text(job['description']!, style: const TextStyle(color: Colors.black87)),
                          ],

                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),

                  // Apply Button
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Applied Successfully!")),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF8C00), Color(0xFFFF6700)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Center(
                        child: Text(
                          "Apply",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w600))),
          Text(value),
        ],
      ),
    );
  }
}
