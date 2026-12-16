import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/menu_model.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class MenuCostom extends StatelessWidget {
  final MenuModel menudata;
  const MenuCostom({super.key,
  required this.menudata
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Image.asset(menudata.image),
          
          
          Expanded(
            child: ListTile(title: TextWidget(title: menudata.text, color: Color(0xff292D32),fontWeight: FontWeight(400),fontsize: 17,),
            subtitle: Text.rich(TextSpan(children: [
            TextSpan(text:menudata.price1,style:TextStyle(
              decoration: TextDecoration.lineThrough,
              color: Color(0xff292D32)
            )  ),
            TextSpan(text: '   '),
            TextSpan(
              
              text: menudata.price2,style:TextStyle(
                fontSize: 16,
                fontWeight: FontWeight(700),
                color: Color(0xff45B8E9)
              )
            )]
            )),
            ),
          ) ,
        
        
           
           
           
           Icon(Icons.arrow_forward_ios)],
          
        ),
        Divider(height: 26,)
      ],
    );
  
  }
}
