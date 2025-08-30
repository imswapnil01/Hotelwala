
import 'package:flutter/material.dart';
import 'package:hotelwala/screens/agent/AgentDashboard.dart';
import 'package:hotelwala/screens/staff/staffdashboard.dart';
import 'Login/agent_login.dart';
import 'Login/owner_login.dart';
import 'Login/staff_login.dart';
import 'Registration/owner_register.dart';
import 'Registration/staff_register.dart';
import 'home_page/dashboard/dashboard.dart';
import 'main_navigation.dart';
import 'screens/owner/ownerdashboard.dart';

void main() {
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotelwala',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MainNavigation(),
        '/ownerLogin': (context) => const OwnerLoginPage(),
        '/staffLogin': (context) => const StaffLoginPage(),
        '/agentlogin': (context) => const AgentLoginPage(),
        '/owner_register': (context) => const OwnerRegistrationPage(),
        '/staff_register': (context) => const StaffRegistrationPage(),
        '/main': (context) => const DashboardPage(),
        '/ownerDashboard': (context) => const OwnerDashboard(),
        '/staffDashboard': (context) => const StaffDashboard(),
        '/agentDashboard': (context) => const AgentDashboard(),




      },
    );
  }
}