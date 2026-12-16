import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/meal_collapsed.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class Cheeseburger extends StatefulWidget {
  final FoodModel food;
  
  const Cheeseburger({super.key, required this.food,});

  @override
  State<Cheeseburger> createState() => _CheeseburgerState();
}

class _CheeseburgerState extends State<Cheeseburger> {
  var counter = 1;
  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(widget.food.image, width: 70),
            SizedBox(width: 7),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TextWidget(title: widget.food.text, color: widget.food.fontColor),
                  TextWidget(title: widget.food.subText, color: widget.food.subtextcolor),
                ],
              ),
            ),

            GestureDetector(
              onTap: () => 
              setState(() {
                if(counter>0){
                counter--;}
              }),
              child: Circle_container(
                colorcontainer: Color(0xff2D3943),
                icon: Icons.remove,
                iconcolor: Color(0xFFFFFFFF),
              ),
            ),
            SizedBox(width: 8),
            Text(counter.toString()),
            SizedBox(width: 8),
            GestureDetector(onTap: () => setState(() {
              counter++;
            }),
              child: Circle_container(
                colorcontainer: Color(0xff2D3943),
                icon: Icons.add,
                iconcolor: Color(0xFFFFFFFF),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class FoodModel {
  final String image;
  final String text;
  final Color fontColor;
  final String subText;
  final Color subtextcolor;
  FoodModel({
    required this.image,
    required this.text,
    required this.fontColor,
    required this.subText,
    required this.subtextcolor,
  });
}

List<FoodModel> details = [
  FoodModel(
    image: "assets/medium potato.png",
    text: "BBQ Sauce",
    fontColor: Color(0xff292D32),
    subtextcolor: Color(0xFFFFFFFF),
    subText: " ",
  ),
  FoodModel(
    image: "assets/beef.png",
    text: "Beef Patty",
    fontColor: Color(0xff292D32),
    subText: "\$1.59 ea",
    subtextcolor: Color(0xffEA985B),
  ),
  FoodModel(
    image: "assets/Cheese1.png",
    text: "Cheese",
    fontColor: Color(0xff292D32),
    subText: "\$0.59 ea ",
    subtextcolor: Color(0xffEA985B),
  ),
  FoodModel(
    image: "assets/banana.png",
    text: "Banana Peppers",
    fontColor: Color(0xff292D32),
    subtextcolor: Color(0xFFFFFFFF),
    subText: " ",
  ),
  FoodModel(
    image: "assets/lettuce.png",
    text: "Lettuce",
    fontColor: Color(0xff292D32),
    subtextcolor: Color(0xFFFFFFFF),
    subText: " ",
  ),
  FoodModel(
    image: "assets/medium potato.png",
    text: "Chipotle Sauce",
    fontColor: Color(0xff292D32),
    subtextcolor: Color(0xFFFFFFFF),
    subText: " ",
  ),
];
