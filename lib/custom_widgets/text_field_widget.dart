import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
              cursorColor: Colors.black,
              decoration: InputDecoration(
                hintText: "Search Food, Restaurants etc.",
                helperStyle: TextStyle(
                  fontSize: 14,
                  color: Color(0xff7C7C7C),
                  fontWeight: FontWeight.w600,
                ),
                prefixIcon: Icon(Icons.search, color: Color(0xff45B8E9)),
                
                filled: true,
                fillColor: Color(0xffF2F3F2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            );
  }
}