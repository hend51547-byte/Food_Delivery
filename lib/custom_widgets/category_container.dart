import 'package:flutter/material.dart';
import 'package:food_delivery/model/category_data.dart';

class CategoryContainer extends StatelessWidget {
  final CategoryData itemsListData;
  final VoidCallback onTap;
  final bool isSelected;
  const CategoryContainer({super.key, required this.itemsListData, required this.onTap, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: isSelected?Color(0xff46505D):Color(0xffEFF2F5),
        ),
        child: Center(
          child: Text(itemsListData.text,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight(400),
            color: isSelected?Colors.white:Colors.black
          ),),
        ),
      ),
    );
  }
}