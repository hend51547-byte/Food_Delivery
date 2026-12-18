import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/bottom_nav_bar_screen.dart';

class BottonNavBar extends StatelessWidget {
  const BottonNavBar({super.key, required this.width, required this.text, required this.nameicon});

  final double width;
  final String text;
  final IconData nameicon;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(
          width * 0.9,
          (width * 0.13).clamp(45.0, 65.0).toDouble(),
        ),
        backgroundColor: Color(0xffBBE8FB),
      ),
      onPressed: () {
        Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => BottomNavBarScreen(),), (route) => false,);
      },
      child: Row(
        mainAxisAlignment: .center,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: .w500,
              color: Colors.white,
            ),
          ),
          SizedBox(width: 10),
          Icon(nameicon, color: Colors.white),
        ],
      ),
    );
  }
}
