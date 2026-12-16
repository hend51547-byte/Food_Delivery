import 'package:flutter/material.dart';

class Fields extends StatelessWidget {
  const Fields({super.key, required this.hinttext, required this.obscuretext,  this.prefixicon,  this.postfixicon,  this.prefixiconcolor,  this.postfixiconcolor});
  final String hinttext;
  final bool obscuretext;
  final IconData? prefixicon;
  final IconData ?postfixicon;
  final Color ?prefixiconcolor;
  final Color ?postfixiconcolor;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText:obscuretext ,
      decoration: InputDecoration(
        prefixIcon: Icon(prefixicon),
        prefixIconColor:prefixiconcolor ,
        suffixIcon:Icon (postfixicon) ,
        suffixIconColor:postfixiconcolor ,
        
        filled: true,
        fillColor: Color(0xffEFF2F5),
        hintText: hinttext,
        hintStyle: TextStyle(color: Color(0xffB3BFCB), fontSize: 17),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.black),
        ),
      ),
    );
  }
}
