import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class OvalWidget extends StatelessWidget {
  final Color containercolor;
  final String text;
  final double fontsize;
  final FontWeight fontweight;
  final Color fontcolor;
  const OvalWidget({
    super.key,
    required this.containercolor,
    required this.fontsize,
    required this.fontweight,
    required this.text,
    required this.fontcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14),
      height: 40,
      decoration: BoxDecoration(
        color: containercolor,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Center(child: TextWidget(title: text,color: fontcolor,)),
    );
  }
}
