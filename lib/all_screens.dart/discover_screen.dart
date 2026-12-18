import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/discover_search_screen.dart';
import 'package:food_delivery/custom_widgets/discover_container_item.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
           Positioned.fill(
                child: Image.asset(
                  "assets/images/map.png",
                  fit: BoxFit.cover,
                ),
              ),

          Positioned(
            top: 25,
            left: 22,
            right: 22,
            child: Row(
              children: [
                Text(
                  "Descover",
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight(400)),
                ),
                Spacer(),
                InkWell(onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => DiscoverSearchScreen(),));
                }, child: InkWell(onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return DiscoverSearchScreen();
                    },
                  ),
                ),


                  
                  child: Icon(Icons.search))),
                SizedBox(width: 25),
                Icon(Icons.shopping_bag_outlined),
              ],
            ),
          ),

          Positioned(
            bottom: 50,
            right: 10,
            left: 10,
            child: SizedBox(
              height: 240,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) =>
                    SizedBox(width: 340, child: DiscoverContainerItem()),
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemCount: 5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
