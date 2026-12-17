import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets/text_field_widget.dart';

class RestaurantSearchScreen extends StatelessWidget {
  const RestaurantSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleSpacing: 0,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_sharp),
        ),
        title: Text(
          "Back",
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              SizedBox(height: 14),

              Text(
                "Search McDonald’s",
                style: TextStyle(fontSize: 36, fontWeight: FontWeight(400)),
              ),

              Row(
                children: [
                  Icon(Icons.location_on_outlined),
                  SizedBox(width: 6),
                  Text(
                    "Bramlea & Sandalwood",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight(400)),
                  ),
                ],
              ),

              SizedBox(height: 12),

              TextFieldWidget(),

              SizedBox(height: 16),

              Text(
                "Popular Keywords",
                style: TextStyle(fontSize: 21, fontWeight: FontWeight(500)),
              ),

              SizedBox(height: 18),

              Wrap(
                spacing: 10,
                runSpacing: 12,
                alignment: WrapAlignment.start,
                children: [
                  PopularKeywordsContainer(
                    text: "Big Mac",
                    containerColor: Color(0xffF4739E),
                  ),
                  PopularKeywordsContainer(
                    text: "Large Fries",
                    containerColor: Color(0xffA66BF2),
                  ),
                  PopularKeywordsContainer(
                    text: "Hash Browns",
                    containerColor: Color(0xff4EB194),
                  ),
                  PopularKeywordsContainer(
                    text: "Happy Meal",
                    containerColor: Color(0xffBEC05D),
                  ),
                  PopularKeywordsContainer(
                    text: "Grilled Chicken Sandwich",
                    containerColor: Color(0xffEA865B),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PopularKeywordsContainer extends StatelessWidget {
  final String text;
  final Color containerColor;

  const PopularKeywordsContainer({
    super.key,
    required this.text,
    required this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: containerColor,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight(400),
          color: Colors.white,
        ),
      ),
    );
  }
}
