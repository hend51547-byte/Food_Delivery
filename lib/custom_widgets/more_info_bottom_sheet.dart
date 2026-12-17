import 'package:flutter/material.dart';

class MoreInfoBottomSheet extends StatelessWidget {
  const MoreInfoBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12,top: 16),
            child: Align(
              alignment: .bottomRight,
              child: Container(
                padding: EdgeInsets.all(13),
                margin: EdgeInsets.only(right: 14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffEFF2F5),
                ),
                child: InkWell(
                  onTap:(){
                     Navigator.pop(context);
                  },
                 child: Icon(Icons.close)
                ),
              ),
            ),
          ),
      
          Padding(
            padding: const EdgeInsets.only(left: 21),
            child: Text(
              "More Info",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight(500)),
            ),
          ),
      
          SizedBox(height: 12),
      
          Container(
            width: double.infinity,
            height: 193,
            margin: EdgeInsets.symmetric(horizontal: 21),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              image: DecorationImage(
                image: AssetImage("assets/images/restaurant_map.png"),
                fit: BoxFit.fill,
              ),
            ),
          ),
      
          SizedBox(height: 16),
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21),
            child: Row(
              children: [
                Icon(Icons.location_on_rounded),
                SizedBox(width: 15.65),
      
                Expanded(
                  child: Text(
                    "10565 Bramlea Road, Brampton,\nON L6R 3P4",
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight(400)),
                  ),
                ),
                
      
                Icon(Icons.copy),
              ],
            ),
          ),
      
          SizedBox(height: 14),
      
          Container(
            margin: EdgeInsets.symmetric(horizontal: 21),
            padding: EdgeInsets.symmetric(horizontal: 22, vertical: 24),
            decoration: BoxDecoration(
              border: Border.all(width: 1.5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(Icons.route),
                SizedBox(width: 7),
      
                Expanded(
                  child: Text(
                    "Get Directions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight(500)),
                  ),
                ),
      
                Text(
                  "1.3 mi",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight(700),
                    color: Color(0xff45B8E9),
                  ),
                ),
              ],
            ),
          ),
      
          Divider(height: 40),
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21.0),
            child: Row(
              children: [
                Icon(Icons.access_time_filled),
                SizedBox(width: 12),
      
                Text(
                  "Open until 12:59 AM",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight(400)),
                ),
              ],
            ),
          ),
      
          Divider(height: 40),
      
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21.0),
            child: Row(
              children: [
                Icon(Icons.star_rate_rounded),
                SizedBox(width: 12),
      
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      "Rated 4.5",
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight(400)),
                    ),
      
                    Text(
                      "(1,491 Ratings)",
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight(400),color: Colors.grey),
                    ),
                    
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 30,)
        ],
      ),
    );
  }
}
