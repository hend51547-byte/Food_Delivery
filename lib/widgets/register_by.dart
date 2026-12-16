import 'package:flutter/material.dart';

class RegisterBy extends StatelessWidget {
  const RegisterBy({super.key, required this.image});
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: Color(0xffD5DEE7)),
      ),
      child: Image.asset(image, width: 24, height: 24, fit: BoxFit.contain),
    );
  }
}
