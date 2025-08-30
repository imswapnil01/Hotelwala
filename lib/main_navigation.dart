import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hotelwala/profile_page/profile.dart';
import 'Menu/menu.dart';
import 'book_staff_page/book_staff.dart';
import 'home_page/dashboard/dashboard.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  bool _isFabOpen = false;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  final List<Widget> _pages = const [
    DashboardPage(),
    BookStaffPage(),
    SizedBox(),
    ProfilePage(),
    StaffMenuPage(),
  ];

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

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );
    _fabAnimation = CurvedAnimation(parent: _fabController, curve: Curves.easeOut);

    _fabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  void _toggleFab() {
    setState(() {
      _isFabOpen = !_isFabOpen;
      if (_isFabOpen) {
        _fabController.forward(from: 0.0);
      } else {
        _fabController.reverse();
      }
    });
  }

  int _previousIndex = 0;

  void _onItemTapped(int index) {
    if (index == 2) {
      _toggleFab();
    } else {
      setState(() {
        _previousIndex = _selectedIndex;
        _selectedIndex = index;
        _isFabOpen = false;
        _fabController.reverse();
      });
    }
  }



  List<Widget> _buildFabButtons() {
    final icons = [
      FontAwesomeIcons.facebookF,
      FontAwesomeIcons.instagram,
      FontAwesomeIcons.linkedinIn,
      FontAwesomeIcons.twitter,
    ];

    final urls = [
      'https://facebook.com',
      'https://instagram.com',
      'https://linkedin.com',
      'https://twitter.com',
    ];

    return List.generate(icons.length, (i) {
      final angle = (-75 + (i * 50)) * (pi / 180);
      final radius = 90.0;

      return Positioned(
        bottom: 60 + (radius * cos(angle) * _fabAnimation.value),
        left: MediaQuery.of(context).size.width / 2 +
            (radius * sin(angle) * _fabAnimation.value) - 28,
        child: Transform.scale(
          scale: _fabAnimation.value,
          child: FloatingActionButton(
            heroTag: 'fab$i',
            backgroundColor: Colors.orange,
            onPressed: () {
              print('Open ${urls[i]}');
              // You can use url_launcher here
            },
            child: FaIcon(icons[i], size: 22, color: Colors.white),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: _selectedIndex != 2
              ? _pages[_selectedIndex]
              : _pages[_previousIndex],
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            selectedItemColor: Colors.orange,
            unselectedItemColor: Colors.grey,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(icon: Icon(Icons.book_online), label: 'Book Staff'),
              BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: 'Join Us'),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
              BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
            ],
          ),
        ),

        if (_isFabOpen) ..._buildFabButtons(),

        // Positioned(
        //   top: 10,
        //   right: 20,
        //   child:
        // ),
      ],
    );
  }
}
