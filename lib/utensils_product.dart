import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/bottom_custom.dart';

class UtensilsProduct extends StatefulWidget {
  const UtensilsProduct({super.key});

  @override
  State<UtensilsProduct> createState() => _UtensilsProductState();
}

bool isFavourite = false;

class _UtensilsProductState extends State<UtensilsProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          children: [
                            InkWell(
                              onTap: () => Navigator.pop(context),
                              child: Icon(Icons.arrow_back),
                            ),
                            SizedBox(width: 3),
                            Expanded(
                              child: Text(
                                "Back",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: .w500,
                                ),
                              ),
                            ),
                            Icon(Icons.ios_share),
                            SizedBox(width: 10),
                            Chip(
                              padding: EdgeInsets.symmetric(
                                horizontal: 1,
                                vertical: 1,
                              ),
                              label: Icon(Icons.more_horiz_outlined),
                              backgroundColor: Colors.white,
                            ),
                          ],
                        ),

                        SizedBox(
                          width: double.infinity,
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final width = constraints.maxWidth;

                              final imageWidth = (width * 0.86)
                                  .clamp(0.0, 350.0)
                                  .toDouble();

                              final imageHeight = (width * 0.57)
                                  .clamp(0.0, 230.0)
                                  .toDouble();

                              return Stack(
                                children: [
                                  Image.asset(
                                    "assets/utensils_products/cutting_board.webp",
                                    fit: BoxFit.contain,
                                    filterQuality: FilterQuality.high,
                                    width: imageWidth,
                                    height: imageHeight,
                                  ),
                                  Positioned(
                                    top: imageHeight * 0.375,
                                    left: imageWidth * 0.43,
                                    right: 0,
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Chip(
                                          label: Text(
                                            "1 YEAR WARRANTY",
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: .w500,
                                            ),
                                          ),
                                          backgroundColor: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),

                        Text(
                          "Chopping Board from Ikea",
                          style: TextStyle(fontSize: 36),
                        ),

                        SizedBox(height: 8),

                        Row(
                          children: [
                            Text(
                              "Brand: ",
                              style: TextStyle(
                                fontSize: 17,
                                color: Color(0xff46505D),
                              ),
                            ),
                            Flexible(
                              child: Image.asset(
                                "assets/brands/ikea.png",
                                width: 80,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(color: Color(0xffEFF2F5)),
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "Product Description",
                            style: TextStyle(fontSize: 21),
                          ),
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xffB3BFCB),
                          ),
                          child: Icon(Icons.remove),
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        SizedBox(height: 7),

                        Text(
                          "You can easily turn the chopping board and use both sides when you prepare food, because it has easy-to-grip slanted edges. You can also use the chopping board as a serving ...",
                          style: TextStyle(
                            fontSize: 17,
                            color: Color(0xff46505D),
                          ),
                        ),

                        SizedBox(height: 7),

                        Align(
                          alignment: .bottomRight,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 21,
                              vertical: 11,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xffFCE2CF),
                              borderRadius: BorderRadius.circular(19),
                            ),
                            child: Text(
                              "+ Read More",
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: .w500,
                                color: Color(0xffEA985B),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 50),
                        BottomCustom(
                          containercolor: Color(0xffEFF2F5),
                          iconcolor: Color(0xffB3BFCB),
                          price: "\$12.00",
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onDoubleTap: () {
                      setState(() {
                        isFavourite = !isFavourite;
                      });
                    },
                    child: BottomCustom(
                      containercolor: isFavourite
                          ? Color(0xffEFF2F5)
                          : Color.fromARGB(244, 242, 184, 224),
                      iconcolor: isFavourite
                          ? Color(0xffB3BFCB)
                          : Color(0xffF4739E),
                      price: "\$6.69",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
