import 'package:flutter/material.dart';
import 'package:food_delivery/all_categories.dart';

class SeeAllCircle extends StatelessWidget {
  const SeeAllCircle({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AllCategoriesScreen()),
        );
      },
      child: Column(
        children: [
          Container(
            width: 92,
            height: 92,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: const Color(0xff29B6F6), width: 1.5),
            ),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.arrow_forward, color: Color(0xff29B6F6), size: 20),
                SizedBox(height: 4),
                Text(
                  'See all',
                  style: TextStyle(
                    color: Color(0xff29B6F6),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
        ],
      ),
    );
  }
}