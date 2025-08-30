import 'package:flutter/material.dart';
import 'edit_profile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Image.asset('assets/hotelwala_logo.png', height: 35),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.orange,
                    child: Icon(Icons.person, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Steve Smith",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _profileRow("Contact", "9970294402"),
                  _profileRow("Age", "22"),
                  _profileRow("Rating", "0.0"),
                  _profileRow("Category", "BAR TENDER"),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const EditProfilePage()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFFF6700)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                    ),
                    child: const Text(
                      "Edit profile",
                      style: TextStyle(color: Color(0xFFFF6700)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // CV Section
            // const Text(
            //   "CVs",
            //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            // ),
            // const SizedBox(height: 10),
            // Container(
            //   padding: const EdgeInsets.all(12),
            //   decoration: BoxDecoration(
            //     color: Colors.white,
            //     borderRadius: BorderRadius.circular(20),
            //     boxShadow: [
            //       BoxShadow(
            //         color: Colors.grey.withOpacity(0.3),
            //         blurRadius: 8,
            //         offset: const Offset(0, 4),
            //       ),
            //     ],
            //   ),
            //   child: Row(
            //     children: [
            //       Container(
            //         padding: const EdgeInsets.all(10),
            //         decoration: BoxDecoration(
            //           color: const Color(0xFFFF6700).withOpacity(0.2),
            //           shape: BoxShape.circle,
            //         ),
            //         child: const Icon(Icons.insert_drive_file, color: Color(0xFFFF6700)),
            //       ),
            //       const SizedBox(width: 12),
            //       const Text("resume.jpg"),
            //     ],
            //   ),
            // ),
            // const SizedBox(height: 20),
            //
            // // KYC Section
            // const Text(
            //   "KYC Details",
            //   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            // ),
            // const SizedBox(height: 10),
            // Container(
            //   padding: const EdgeInsets.all(12),
            //   decoration: BoxDecoration(
            //     color: Colors.white,
            //     borderRadius: BorderRadius.circular(20),
            //     boxShadow: [
            //       BoxShadow(
            //         color: Colors.grey.withOpacity(0.3),
            //         blurRadius: 8,
            //         offset: const Offset(0, 4),
            //       ),
            //     ],
            //   ),
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       const Text(
            //         "Aadhar Image",
            //         style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
            //       ),
            //       const SizedBox(height: 10),
            //       ClipRRect(
            //         borderRadius: BorderRadius.circular(10),
            //         child: Image.asset(
            //           "assets/aadhar_sample.jpg",
            //           height: 150,
            //           width: double.infinity,
            //           fit: BoxFit.cover,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            // const SizedBox(height: 30),
            //
            // // Delete Account Button
            // Center(
            //   child: OutlinedButton.icon(
            //     onPressed: () {
            //       showDialog(
            //         context: context,
            //         builder: (context) => AlertDialog(
            //           title: const Text("Delete Account"),
            //           content: const Text("Are you sure you want to delete your account? This action cannot be undone."),
            //           actions: [
            //             TextButton(
            //               onPressed: () => Navigator.pop(context),
            //               child: const Text("Cancel"),
            //             ),
            //             TextButton(
            //               onPressed: () {
            //                 // Perform delete logic here
            //                 Navigator.pop(context);
            //               },
            //               style: TextButton.styleFrom(foregroundColor: Colors.red),
            //               child: const Text("Delete"),
            //             ),
            //           ],
            //         ),
            //       );
            //     },
            //     icon: const Icon(Icons.delete_forever, color: Colors.red),
            //     label: const Text(
            //       "Delete Account",
            //       style: TextStyle(
            //         color: Colors.red,
            //         fontWeight: FontWeight.bold,
            //         fontSize: 16,
            //       ),
            //     ),
            //     style: OutlinedButton.styleFrom(
            //       side: const BorderSide(color: Colors.red),
            //       shape: RoundedRectangleBorder(
            //         borderRadius: BorderRadius.circular(30),
            //       ),
            //       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            //     ),
            //   ),
            // ),
            //
            // const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _profileRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
