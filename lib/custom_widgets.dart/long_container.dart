

import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class LongContainer extends StatelessWidget {
  final Color containerColor;
  final IconData icon;
  final String text;
  
  const  LongContainer({super.key,required this.containerColor,required this.icon,required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height:56 ,
   
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(18)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon,color: Color(0xFFFFFFFF),),
          TextWidget(title: text, color: Color(0xFFFFFFFF))
        ],
      ),
    );
  }
}