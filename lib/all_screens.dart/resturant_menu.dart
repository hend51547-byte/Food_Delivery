import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/menu_costom.dart';
import 'package:food_delivery/custom_widgets.dart/menu_model.dart';
import 'package:food_delivery/custom_widgets.dart/oval_widget.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';
import 'package:food_delivery/all_screens.dart/meal_collapsed.dart';

class ResturantMenu extends StatefulWidget {
  const ResturantMenu({super.key});

  @override
  State<ResturantMenu> createState() => _ResturantMenuState();
}

class _ResturantMenuState extends State<ResturantMenu> {
  String isSelected = "breakfast";
  int menueSelected = 1;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.arrow_back),
                  ),
                  SizedBox(width: 10.5),
                  Expanded(
                    child: TextWidget(
                      title: "back",
                      fontWeight: FontWeight(514),
                      fontsize: 14,
                      color: Color(0xff292D32),
                    ),
                  ),
                  Icon(Icons.more_horiz),
                  SizedBox(width: 9),
                  Icon(Icons.search),
                  SizedBox(width: 9),
                  Icon(Icons.shopping_bag),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  SizedBox(height: 17),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Color(0xffDD443D),
                    ),
                    child: Image.asset("assets/image 1.png"),
                  ),
                  SizedBox(width: 13),
                  Expanded(
                    child: ListTile(
                      title: TextWidget(
                        title: "McDonald’s",
                        fontWeight: FontWeight(400),
                        fontsize: 24,
                        color: Color(0xff292D32),
                      ),
                      subtitle: Row(
                        children: [
                          Icon(Icons.location_on_outlined),
                          SizedBox(width: 5),
                          Expanded(
                            child: TextWidget(
                              title: "Bramlea & Sandalwood",
                              fontWeight: FontWeight(400),
                              fontsize: 14,
                              color: Color(0xff292D32),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Color(0xffEFF2F5),
                    ),
                    child: Icon(
                      Icons.favorite_rounded,
                      color: Color(0xffB3BFCB),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 18),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 21),
              color: Color(0xffEFF2F5),
              width: width,
              height: 59,

              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() => isSelected = "breakfast");
                      },

                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: TextWidget(
                          title: "Breakfast Menu",
                          fontWeight: FontWeight(400),
                          fontsize: 17,
                          color: isSelected == "breakfast"
                              ? Color(0xff292D32)
                              : Color(0xffB3BFCB),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() => isSelected = "lunch");
                      },

                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: TextWidget(
                          title: "Lunch & Dinner",
                          fontWeight: FontWeight(400),
                          fontsize: 17,
                          color: isSelected == "lunch"
                              ? Color(0xff292D32)
                              : Color(0xffB3BFCB),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        setState(() => isSelected = "overnight");
                      },

                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: TextWidget(
                          title: "overnight Menu",
                          fontWeight: FontWeight(400),
                          fontsize: 17,
                          color: isSelected == "overnight"
                              ? Color(0xff292D32)
                              : Color(0xffB3BFCB),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: width,
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => setState(() {
                          menueSelected = 1;
                        }),
                        child: Chip(
                          label: SizedBox(
                            width: double.infinity,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: TextWidget(
                                title: "Today’s Deals",
                                color: menueSelected == 1
                                    ? Color(0xffFFFFFF)
                                    : Color(0xff46505D),
                              ),
                            ),
                          ),
                          backgroundColor: menueSelected == 1
                              ? Color(0xff46505D)
                              : Color(0xffEFF2F5),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Color(0xffffffff)),
                            borderRadius: BorderRadiusGeometry.circular(50),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: InkWell(
                        onTap: () => setState(() {
                          menueSelected = 2;
                        }),
                        child: Chip(
                          label: SizedBox(
                            width: double.infinity,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: TextWidget(
                                title: "Burger Meals",
                                color: menueSelected == 2
                                    ? Color(0xffFFFFFF)
                                    : Color(0xff46505D),
                              ),
                            ),
                          ),
                          backgroundColor: menueSelected == 2
                              ? Color(0xff46505D)
                              : Color(0xffEFF2F5),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Color(0xffffffff)),
                            borderRadius: BorderRadiusGeometry.circular(50),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: InkWell(
                        onTap: () => setState(() {
                          menueSelected = 3;
                        }),
                        child: Chip(
                          label: SizedBox(
                            width: double.infinity,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: TextWidget(
                                title: "Chicken & Fish",
                                color: menueSelected == 3
                                    ? Color(0xffFFFFFF)
                                    : Color(0xff46505D),
                              ),
                            ),
                          ),
                          backgroundColor: menueSelected == 3
                              ? Color(0xff46505D)
                              : Color(0xffEFF2F5),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(color: Color(0xffffffff)),
                            borderRadius: BorderRadiusGeometry.circular(50),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 25),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: GridView.builder(
                  itemCount: menuInfo.length,
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,

                    mainAxisExtent: 120,
                  ),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MealCollapsed(),
                          ),
                        );
                      },
                      child: MenuCostom(menudata: menuInfo[index]),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
