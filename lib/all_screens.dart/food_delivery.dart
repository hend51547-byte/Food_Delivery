import 'package:flutter/material.dart';
m_shamel
import 'package:food_delivery/onborder_screen.dart';
=======
import 'package:food_delivery/all_screens.dart/change_location.dart';
import 'package:food_delivery/all_screens.dart/edit_add_on.dart';
import 'package:food_delivery/all_screens.dart/edit_address.dart';
import 'package:food_delivery/all_screens.dart/location.dart';
import 'package:food_delivery/all_screens.dart/meal_collapsed.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:food_delivery/all_screens.dart/resturant_menu.dart';
 main

class FoodDelivery extends StatelessWidget {
  const FoodDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
 m_shamel
      home: OnborderScreen(),
=======
      home:ResturantMenu()
      
 main
    );
  }
}
