import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/restaurant_screen.dart';

class DiscoverContainerItem extends StatelessWidget {
  const DiscoverContainerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                child: Image.asset(
                  "assets/images/maclogo.png",
                  width: 44,
                  height: 44,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "McDonald’s",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight(400),
                      ),
                    ),

                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: Color(0xffB3BFCB),
                          size: 12,
                        ),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            "Bramlea & Sandalwood",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight(500),
                              color: Color(0xffB3BFCB),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.all(13),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xffEFF2F5),
                ),
                child: Icon(Icons.favorite, color: Color(0xffB3BFCB)),
              ),
            ],
          ),

          Divider(height: 40, thickness: 1, color: Color(0xffEFF2F5)),

          Row(
            children: [
              Image.asset("assets/images/Vector.png"),

              SizedBox(width: 5.32),
              Text(
                "200m",
                style: TextStyle(fontSize: 12, fontWeight: FontWeight(500)),
              ),

              SizedBox(
                height: 20,
                child: VerticalDivider(color: Color(0xffD5DEE7), width: 30),
              ),

              Icon(Icons.star_outlined, color: Colors.amber),
              Icon(Icons.star_outlined, color: Colors.amber),
              Icon(Icons.star_outlined, color: Colors.amber),
              Icon(Icons.star_outlined, color: Color(0xffD5DEE7)),

              SizedBox(width: 6),

              Text(
                "(1,293)",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight(500),
                  color: Color(0xffB3BFCB),
                ),
              ),

              Spacer(),

              Text(
                "OPEN",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight(500),
                  color: Color(0xff28B996),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Expanded(
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return RestaurantScreen();
                      },
                    ),
                  ),

                  child: FoodContainer(image: "assets/images/food1.png"),
                ),
              ),

              SizedBox(width: 11.33),

              Expanded(
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return RestaurantScreen();
                      },
                    ),
                  ),
                
                  child: FoodContainer(image: "assets/images/food2.png"),
                ),
              ),

              SizedBox(width: 11.33),

              Expanded(
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return RestaurantScreen();
                      },
                    ),
                  ),
                
                  child: FoodContainer(image: "assets/images/food4.png"),
                ),
              ),

              SizedBox(width: 11.33),

              Expanded(
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return RestaurantScreen();
                      },
                    ),
                  ),
                
                  child: FoodContainer(image: "assets/images/food3.png"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FoodContainer extends StatelessWidget {
  final String image;
  const FoodContainer({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xffEFF2F5),
      ),
      child: Image.asset(image),
    );
  }
}
