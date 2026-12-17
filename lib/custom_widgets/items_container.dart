import 'package:flutter/material.dart';
import 'package:food_delivery/model/items_data.dart';

class ItemsContainer extends StatelessWidget {
  final ItemsData itemsData;
  const ItemsContainer({super.key, required this.itemsData});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 15),
      child: Row(
        children: [
          Image.asset(itemsData.image, width: 118.35),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  itemsData.text,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight(400)),
                ),
            
                SizedBox(height: 2),
            
                Row(
                  children: [
                    Text(
                      itemsData.price1,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight(400),
                      decoration: TextDecoration.lineThrough,),
                    ),
                    SizedBox(width: 9,),
                    Text(
                      itemsData.price1,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight(700),color: Color(0xff45B8E9)),
                    ),
                  ],
                ),
                
              ],
            ), 
          ),

          SizedBox(width: 18,),
          Icon(Icons.arrow_forward_ios_rounded)
        ],
      ),
    );
  }
}
