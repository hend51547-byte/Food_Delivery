import 'package:flutter/material.dart';

class TrendingCard extends StatelessWidget {
  final String name;
  final String distance;
  final String image;
  final String logo;

  const TrendingCard({
    super.key,
    required this.name,
    required this.distance,
    required this.image,
    required this.logo,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              image,
              width: 240,
              height: 115,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ClipOval(
                child: Image.asset(
                  logo,
                  width: 38,
                  height: 38,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff181725),
                    ),
                  ),
                  Text(
                    distance,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}