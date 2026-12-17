import 'package:flutter/material.dart';

import 'package:food_delivery/model/recommended_items_data.dart';

class SearchItem extends StatelessWidget {
  final RecommendedItemsData recommendedItems;
  final String? addImage;
  final double? width;
  
  const SearchItem({super.key, required this.recommendedItems, this.addImage, this.width});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 29, left: 21),
      child: Row(
        children: [
          Image.asset(recommendedItems.image,
          width: width != null ? 36 : null,
        ),
          SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  recommendedItems.txt1,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight(400)),
                ),
                SizedBox(height: 5,),
                Row(
                  children: [
                    if (addImage != null) ...[
                      Image.asset(addImage!, height: 20,width: 20,),
                      SizedBox(width: 5),
                    ],

                    Text(
                      recommendedItems.txt2,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight(400),
                        color: Colors.grey
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Icon(Icons.arrow_forward_ios_rounded),
        ],
      ),
    );
  }
}
