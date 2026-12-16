

import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/discover_screen.dart';


class FoodDelivery extends StatelessWidget {
  const FoodDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white
      ),
      home:DiscoverScreen(),
      
    );
  }
}