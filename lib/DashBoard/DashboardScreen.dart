import 'package:flutter/material.dart';
import 'package:messmeals_deliverypaartner/DelievryScreen/DeliveriesScreen.dart';
import 'package:messmeals_deliverypaartner/HomeScreen/HomeScreen.dart';
import 'package:messmeals_deliverypaartner/OrderScreen/OrderScreen.dart';
import 'package:messmeals_deliverypaartner/ProfileScreen/ProfileScreen.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
     HomeScreen(),
    const DeliveryScreen(),
   OrdersScreen(),
   ProfileScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Color(0xff0D47A1),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.inventory_2), label: "Deliveries"),
          BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month), label: "Subscriptions"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
