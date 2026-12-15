import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class BottomCustom extends StatefulWidget {
  final Color containercolor;
  final Color iconcolor;
  final String price;

  const BottomCustom({
    super.key,
    required this.containercolor,
    required this.iconcolor,
    required this.price,
  });

  @override
  State<BottomCustom> createState() => _BottomCustomState();
}

class _BottomCustomState extends State<BottomCustom> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 30),
      child: Expanded(
        flex:62,
        child: Row(
          children: [
            Container(
              height: 62,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: widget.containercolor,
              ),
              child: Icon(Icons.favorite_rounded, color: widget.iconcolor),
            ),
        
            SizedBox(width: 18),
            Expanded(
              flex:268,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 22),
                height: 62,
                width: 268,
                decoration: BoxDecoration(
                  color: Color(0xff292D32),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Icon(Icons.shopping_bag, color: Color(0xFFFFFFFF)),
                    SizedBox(width: 10),
                    TextWidget(
                      title: "Add to Bag",
                      color: Color(0xFFFFFFFF),
                      fontWeight: FontWeight(500),
                      fontsize: 18,
                    ),
                    Spacer(),
                    TextWidget(title: widget.price, color: Color(0xff45B8E9)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
