// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/meal_collapsed.dart';
import 'package:food_delivery/all_screens.dart/restaurant_search_screen.dart';
import 'package:food_delivery/custom_widgets/category_container.dart';
import 'package:food_delivery/custom_widgets/items_container.dart';
import 'package:food_delivery/custom_widgets/more_info_bottom_sheet.dart';
import 'package:food_delivery/custom_widgets/more_option_bottom_sheet.dart';
import 'package:food_delivery/custom_widgets/tab_bar_widget.dart';
import 'package:food_delivery/model/category_data.dart';
import 'package:food_delivery/model/items_data.dart';
import 'package:food_delivery/all_screens.dart/resturant_menu.dart';

class RestaurantScreen extends StatefulWidget {
  const RestaurantScreen({super.key});

  @override
  State<RestaurantScreen> createState() => _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () => Navigator.maybePop(context),
          child: Icon(Icons.arrow_back_sharp),
        ),
        titleSpacing: 0,
        title: Text(
          "Back",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),

        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                isDismissible: false,
                backgroundColor: Colors.white,
                context: context,
                builder: (context) {
                  return MoreOptionBottomSheet();
                },
              );
            },
            icon: Icon(Icons.more_horiz_rounded),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => RestaurantSearchScreen(),
                ),
              );
            },
            icon: Icon(Icons.search),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.shopping_bag_outlined)),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                "assets/images/restaurant.png",
                width: width,
                fit: BoxFit.cover,
              ),

              SizedBox(height: 21),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: Row(
                  children: [
                    Image.asset("assets/images/maclogo.png", fit: BoxFit.cover),

                    SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "McDonald’s",
                                style: TextStyle(
                                  fontSize: 36,
                                  fontWeight: FontWeight(400),
                                ),
                              ),

                              Container(
                                padding: EdgeInsets.all(11),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xffEFF2F5),
                                ),
                                child: Icon(
                                  Icons.favorite,
                                  color: Color(0xffB3BFCB),
                                ),
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              Icon(Icons.location_on_outlined),
                              SizedBox(width: 5),
                              Expanded(
                                child: Text(
                                  "Bramlea & Sandalwood",
                                  style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight(400),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              DetailsContainer(),

              SizedBox(height: 18),

              TabBarWidget(),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ResturantMenu(),
                    ),
                  );
                },
                child: const Text("View Full Menu"),
              ),

              SizedBox(height: 18),

              LayoutBuilder(
                builder: (context, constraints) {
                  final itemWidth =
                      (constraints.maxWidth - 30) / categores.length;
                  if (width < 600) {
                    return Padding(
                      
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: SizedBox(
                        height: 50,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) => CategoryContainer(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            isSelected: selectedIndex == index,
                            itemsListData: categores[index],
                          ),
                          separatorBuilder: (context, index) =>
                              SizedBox(width: 11),
                          itemCount: categores.length,
                        ),
                      ),
                    );
                  }
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SizedBox(
                      height: 50,

                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) => SizedBox(
                          width: itemWidth,
                          child: CategoryContainer(
                            onTap: () {
                              setState(() {
                                selectedIndex = index;
                              });
                            },
                            isSelected: selectedIndex == index,
                            itemsListData: categores[index],
                          ),
                        ),
                        separatorBuilder: (context, index) =>
                            SizedBox(width: 15),
                        itemCount: categores.length,
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 20),

              SizedBox(
                height: 150,
                child: ListView.separated(
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MealCollapsed()),
                    ),
                    child: ItemsContainer(itemsData: items[index]),
                  ),
                  separatorBuilder: (context, index) => Divider(height: 30),
                  itemCount: items.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailsContainer extends StatelessWidget {
  const DetailsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 17.5, vertical: 19),
      margin: EdgeInsets.symmetric(horizontal: 21),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xffEFF2F5),
      ),
      child: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Items(iconData: Icons.star, text: "Ratings: 4.5"),
              SizedBox(height: 13),
              Items(iconData: Icons.inventory, text: "Delivers in 15-20 min"),
              SizedBox(height: 13),
              Items(iconData: Icons.dashboard, text: "Burgers"),
            ],
          ),

          InkWell(
            onTap: () {
              showModalBottomSheet(
                isScrollControlled: true,
                isDismissible: false,
                backgroundColor: Colors.white,
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.88,
                ),
                context: context,
                builder: (context) {
                  return MoreInfoBottomSheet();
                },
              );
            },
            child: Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Icon(Icons.arrow_forward_ios_rounded),
            ),
          ),
        ],
      ),
    );
  }
}

class Items extends StatelessWidget {
  final IconData iconData;
  final String text;
  const Items({super.key, required this.iconData, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(iconData, color: Color(0xff292D32)),
        SizedBox(width: 7),
        Text(text, style: TextStyle(fontSize: 17, fontWeight: FontWeight(400))),
      ],
    );
  }
}
