import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets/search_item.dart';
import 'package:food_delivery/custom_widgets/text_field_widget.dart';
import 'package:food_delivery/model/recommended_items_data.dart';

class DiscoverSearchScreen extends StatelessWidget {
  const DiscoverSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_sharp)
        ),
        titleSpacing: 0,
        title: Text(
          "Back",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ),
      
      body: SafeArea(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 21),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [

                  Text("Discover",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight(400)
                  ),),

                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12,vertical: 13),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 247, 231, 236),
                      borderRadius: BorderRadius.circular(12)
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.tune ,color: Color(0xffF4739E),),
                        SizedBox(width: 8,),

                        Text("Filter",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight(500),
                          color: Color(0xffF4739E),
                        ),)
                      ],
                    ),
                  ),
                ],
              ),

            ),

            SizedBox(height: 15,),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 21),
              child: TextFieldWidget(),
            ),

            SizedBox(height: 20,),

            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 21),

              child: Text("Recommended",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight(500)
              ),),
            ),

            SizedBox(height: 18,),

            Expanded(
              child: ListView.separated(
                itemBuilder: (context, index) => SearchItem(
                  recommendedItems: recItems[index],
                  addImage: index ==0 ? "assets/images/kfc.png" : null,
                  width: index == 0 ? null :36,
                ), 
                separatorBuilder: (context, index) => Divider(height: 35,), 
                itemCount: recItems.length
              ),
            ),



          ],
        )
      ),
    );
  }
}