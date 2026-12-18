import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/discover_screen.dart';
import 'package:food_delivery/all_screens.dart/profile_screen.dart';
import 'package:food_delivery/home_screen.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  int currentIndex= 0;
  List<Widget> screens=[
    HomeScreen(),
    DiscoverScreen(),
    DiscoverScreen(),

    DiscoverScreen(),
    ProfileScreen(),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex =value;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xff181725),
        unselectedItemColor: const Color(0xff7C7C7C),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(
            icon: Icon(Icons.radio_button_checked),
            label: 'Discover',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.directions_car_outlined),
            label: 'Drivethru',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: ClipOval(
              child: Image.asset(
                'assets/Profile.png',
                width: 24,
                height: 24,
                fit: BoxFit.cover,
              ),
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
