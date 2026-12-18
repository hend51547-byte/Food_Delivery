import 'package:flutter/material.dart';

class BottonNavBar extends StatelessWidget {
  const BottonNavBar({super.key, required this.width, required this.text, required this.nameicon, required this.onPressed});
final VoidCallback onPressed;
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
      onPressed: onPressed,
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
