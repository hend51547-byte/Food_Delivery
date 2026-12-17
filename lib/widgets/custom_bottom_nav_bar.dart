import 'package:flutter/material.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xff181725),
      unselectedItemColor: const Color(0xff7C7C7C),
      selectedFontSize: 12,
      unselectedFontSize: 12,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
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
    );
  }
}