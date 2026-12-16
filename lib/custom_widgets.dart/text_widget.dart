import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  final String title;
  final double ?fontsize;
  final FontWeight ?fontWeight;
  final Color color;
  const TextWidget({
    super.key,
    required this.title,
     this.fontWeight,
     this.fontsize,
    required this.color
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(fontSize: fontsize, fontWeight: fontWeight,color: color),
    );
  }
}
