import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.image,
    required this.text,
    this.oldprice,
    required this.newprice,
  });
  final String image;
  final String text;
  final String? oldprice;
  final String newprice;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Color(0xffEFF2F5)),
      ),
      padding: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Image.asset(
            image,
            width: double.infinity,
            height: 100,
            fit: BoxFit.contain,
          ),
          SizedBox(height: 3),
          Text(text, style: TextStyle(fontSize: 17)),
          Wrap(
            spacing: 3,
            children: [
              if (oldprice != null) ...[
                Text(
                  oldprice!,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xff292D32),
                    fontWeight: .w700,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
              Text(
                newprice,
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xff45B8E9),
                  fontWeight: .w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductModel {
  final String image;
  final String text;
  final String? oldprice;
  final String newprice;

  const ProductModel({
    required this.image,
    required this.text,
    this.oldprice,
    required this.newprice,
  });
}

List<ProductModel> products = [
  ProductModel(
    image: "assets/utensils_products/blue_cup.webp",
    text: "Le Creuset Dark Blue 500ml Cup",
    oldprice: "\$46.90",
    newprice: "\$30.59",
  ),

  ProductModel(
    image: "assets/utensils_products/white_potholder.webp",
    text: "Tefal White Potholder",
    newprice: "\$33.90",
  ),

  ProductModel(
    image: "assets/utensils_products/black_pan.webp",
    text: "Circulon Matte Black Pan",
    newprice: "\$51.90",
  ),

  ProductModel(
    image: "assets/utensils_products/cutting_board.webp",
    text: "Cutting Board from Ikea",
    newprice: "\$12.00",
  ),
];
