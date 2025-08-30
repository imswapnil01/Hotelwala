import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../Registration/staff_register.dart';
import 'category.dart';
import 'job_vacancy.dart';

class DashboardPage extends StatelessWidget {

  const DashboardPage({super.key});



  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final userRole = args?['userRole'] ?? 'unknown';
    final List<Map<String, String>> jobs = [
      {
        'hotel': 'Hotel Fish Point',
        'contact': '7517291212',
        'location': 'Pune, Maharashtra',
        'type': 'House Keeping',
        'experience': '1-2 years',
        'salary': '₹12,000 - ₹15,000',
        'stay': 'Included',
        'hours': '9 AM - 6 PM',
        'vacancy':'2',
        'description':'House Keeping Role',
        'image': 'assets/hotelimage2.jpg',
        'date': '5 days ago',
      },
      {
        'hotel': 'Ocean View Inn',
        'contact': '9876543210',
        'location': 'Mumbai',
        'type': 'Receptionist',
        'experience': '2-3 years',
        'salary': '₹15,000 - ₹18,000',
        'stay': 'Included',
        'hours': '10 AM - 7 PM',
        'vacancy':'2',
        'description':'Receptionist',
        'image': 'assets/hotelimage1.jpg',
        'date': '2 days ago',
      },
    ];
    return Scaffold(
      backgroundColor: const Color(0xFFF0F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset('assets/hotelwala_logo.png', height: 35),
            ElevatedButton(
              onPressed: () => _showLoginRoleDialog(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text("Login", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        centerTitle: false,


      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Categories Heading + View More
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Categories",
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 60,
                        height: 4,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF8C00), Color(0xFFFF6700)],
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AllCategoriesPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "View more",
                      style: TextStyle(
                        color: Color(0xFFFF6700),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Grid
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildCard("assets/south_indian.jpg", "SOUTH INDIAN"),
                  _buildCard("assets/bell_boy.jpg", "BELL BOY"),
                  _buildCard("assets/bartender.jpg", "BARTENDER"),
                  _buildCard("assets/Banquet.jpg", "BANQUET"),
                ],
              ),
              const SizedBox(height: 30),

              // Job Vacancy Heading + View More
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Job Vacancy",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        width: 50,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const JobVacanciesPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "View more",
                      style: TextStyle(
                        color: Color(0xFFFF6700),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Column(
                children: jobs.map((job) => _jobCard(context, job)).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String imagePath, String title) {
    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLoginRoleDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade200, Colors.orange.shade600],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.login, size: 50, color: Colors.white),
                SizedBox(height: 12),
                Text(
                  'Login As',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 24),
                _buildLoginButton(
                  icon: Icons.business,
                  label: 'Hotel Owner',
                  color: Colors.deepOrange,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/ownerLogin');
                  },
                ),
                SizedBox(height: 14),
                _buildLoginButton(
                  icon: Icons.person,
                  label: 'Staff',
                  color: Colors.deepOrangeAccent,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/staffLogin');
                  },
                ),
                SizedBox(height: 14),
                _buildLoginButton(
                  icon: Icons.account_box,
                  label: 'Agent',
                  color: Colors.orange,
                  onTap: () {
                    Navigator.pop(context);
                    Future.delayed(Duration.zero, () {
                      Navigator.pushNamed(context, '/agentlogin');
                    });
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoginButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      icon: Icon(icon, color: Colors.white),
      label: Text(
        label,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
      ),
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size(double.infinity, 50),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        elevation: 6,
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
          builder: (context) {
            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.7,
              minChildSize: 0.5,
              maxChildSize: 0.95,
              builder: (context, scrollController) {
                return SingleChildScrollView(
                  controller: scrollController,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: _jobDetailsBottomSheet(context,job),
                  ),
                );
              },
            );
          },
        );


      },
        child: Card(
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
    );
  }

  Widget _jobDetailsBottomSheet(BuildContext context, Map<String, String> job) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75, // Fix: give explicit height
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

            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.business, color: Colors.orange),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "Hotel Fish Point",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      Icon(Icons.location_on, color: Colors.orange),
                      SizedBox(width: 10),
                      Text("Pune"),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      Icon(Icons.phone, color: Colors.orange),
                      SizedBox(width: 10),
                      Text("7517291212"),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const Text(
                    "Job Details",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  _infoRow("Category", "Housekeeping"),
                  _infoRow("Hire People", "1"),
                  _infoRow("Salary Range", "₹8000 - ₹9000"),
                  _infoRow("Duty Hours", "8"),
                  _infoRow("No. of Days Off", "1"),
                  const SizedBox(height: 20),
                ],
              ),
            ),


          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Hold on!"),
                  content: const Text("You need to register before applying."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const StaffRegistrationPage(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                      child: const Text("OK", style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              width: double.infinity,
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
