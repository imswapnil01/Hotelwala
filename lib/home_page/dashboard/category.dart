import 'package:flutter/material.dart';

class AllCategoriesPage extends StatefulWidget {
  const AllCategoriesPage({super.key});

  @override
  State<AllCategoriesPage> createState() => _AllCategoriesPageState();
}

class _AllCategoriesPageState extends State<AllCategoriesPage> {
  final List<Map<String, String>> allCategories = [
    {"image": "assets/south_indian.jpg", "title": "SOUTH INDIAN"},
    {"image": "assets/bell_boy.jpg", "title": "BELL BOY"},
    {"image": "assets/bartender.jpg", "title": "BARTENDER"},
    {"image": "assets/Banquet.jpg", "title": "BANQUET"},
    {"image": "assets/manager.jpg", "title": "MANAGER"},
    {"image": "assets/housekeeping.jpg", "title": "HOUSEKEEPING"},
    {"image": "assets/chef.jpg", "title": "CHEF"},
    {"image": "assets/front_desk.jpg", "title": "FRONT DESK"},
  ];

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> filteredCategories = allCategories
        .where((category) => category['title']!
        .toLowerCase()
        .contains(searchText.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Image.asset('assets/hotelwala_logo.png', height: 35),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchText = value;
                  });
                },
                decoration: const InputDecoration(
                  hintText: "Search categories...",
                  prefixIcon: Icon(Icons.search),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Grid View or No Results
            Expanded(
              child: filteredCategories.isNotEmpty
                  ? GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: filteredCategories
                    .map((category) => _buildCard(
                    category['image']!, category['title']!))
                    .toList(),
              )
                  : Center(
                child: Text(
                  "No results found",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ),
          ],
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
              borderRadius:
              const BorderRadius.vertical(top: Radius.circular(20)),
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
}
