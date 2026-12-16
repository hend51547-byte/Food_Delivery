import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class DrinkType extends StatefulWidget {
  final String image;
  final String title;
  final int num;

  const DrinkType({
    super.key,
    required this.image,
    required this.title,
    required this.num,
  });

  @override
  State<DrinkType> createState() => _DrinkTypeState();
}

class _DrinkTypeState extends State<DrinkType> {
  

  @override
  Widget build(BuildContext context) {
    return 
    
    
     Row(
      children: [
        Image.asset(widget.image),
        SizedBox(width: 10),
        TextWidget(
          title: widget.title,
          color: Color(0xff292D32),
          fontWeight: FontWeight(400),
          fontsize: 17,
        ),
       
        Spacer(),
        Radio(value: widget.num,),
       
      ],
    );
  }
}
