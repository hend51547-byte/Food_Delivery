import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/edit_add_on.dart';
import 'package:food_delivery/custom_widgets.dart/bottom_custom.dart';
import 'package:food_delivery/custom_widgets.dart/cheeseburger.dart';
import 'package:food_delivery/custom_widgets.dart/drink_type.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class MealCollapsed extends StatefulWidget {
  const MealCollapsed({super.key});

  @override
  State<MealCollapsed> createState() => _MealCollapsedState();
}

class _MealCollapsedState extends State<MealCollapsed> {
  int? isSelected;
  int? selectedvalue;
  final List<String> juiceNames = [
    "Fruit Punch Juice",
    "Orange Juice",
    "Ginger Shot Juice",
    "Sweet Guava Juice",
    "Tangy Tomato Juice",
  ];
  final List<String> juiceImages = [
    "assets/punch juice.png",
    "assets/orange huice.png",
    "assets/Ginger huice.png",
    "assets/sweet Guva juice.png",
    "assets/tang juice.png",
  ];
  bool isFavourite = false;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.arrow_back),
                        ),
                        Expanded(
                          child: TextWidget(
                            title: "Back",
                            color: Color(0xff292D32),
                            fontWeight: FontWeight(500),
                            fontsize: 14,
                          ),
                        ),

                        Icon(Icons.list),
                        SizedBox(width: 30),
                        Icon(Icons.shopping_bag),
                      ],
                    ),
                    SizedBox(height: 30),

                    FittedBox(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset("assets/Big western.png"),
                          SizedBox(height: 6),
                          TextWidget(
                            title: "Western BBQ\nCheeseburger Meal",
                            color: Color(0xff292D32),
                            fontWeight: FontWeight(400),
                            fontsize: 36,
                          ),
                          SizedBox(height: 6.5),
                          Row(
                            children: [
                              TextWidget(
                                title: "340-400 Cals",
                                color: Color(0xffB3BFCB),
                                fontsize: 14,
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.help_outline_rounded),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),

              RowItem(
                title: "Side Item",
                subtitle: "REQUIRED",
                widget: [
                  RadioGroup(
                    groupValue: isSelected,
                    onChanged: (value) => setState(() {
                      isSelected = value;
                    }),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 21),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Image.asset("assets/medium potato.png"),
                              Text("Medium Fries"),
                              Spacer(),
                              Radio(value: 1, activeColor: Color(0XFFF4739E)),
                            ],
                          ),

                          SizedBox(height: 19),
                          Row(
                            children: [
                              Image.asset("assets/large fries.png"),
                              SizedBox(width: 2),
                              Expanded(
                                child: TextWidget(
                                  title: "Large Fries",
                                  color: Color(0xff292D32),
                                ),
                              ),

                              TextWidget(
                                title: "+\$2.99",
                                color: Color(0xff292D3299),
                                fontWeight: FontWeight(400),
                                fontsize: 13,
                              ),
                              Spacer(),
                              Radio(value: 2, activeColor: Color(0XFFF4739E)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 5),
              RowItem(
                title: "Drinks",
                subtitle: "  REQUIRED   ",
                widget: [
                  RadioGroup(
                    groupValue: isSelected,
                    onChanged: (v) => setState(() {
                      isSelected = v;
                    }),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 21),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Soft Drinks"),
                              Radio(value: 3, activeColor: Color(0XFFF4739E)),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Juices"),
                              Radio(value: 4, activeColor: Color(0XFFF4739E)),
                            ],
                          ),
                          GestureDetector(
                            onTap: () async {
                              final result = await Navigator.push<int>(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditAddOn(
                                    initialSelection: selectedvalue ?? 1,
                                  ),
                                ),
                              );
                              if (!mounted || result == null) return;
                              setState(() => selectedvalue = result);
                            },
                            child: Container1(
                              Text: juiceNames[(selectedvalue ?? 1) - 1],
                              border: Color(0xffB3BFCB),
                              fontColor: Color(0xff292D32),
                              image: juiceImages[(selectedvalue ?? 1) - 1],
                              width: 358,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),

              RowItem(
                title: "Edit Cheeseburger",
                subtitle: " ",
                widget: [
                  Column(
                    children: [
                      Container1(
                        Text: "Sesame Seed Bun",
                        border: Color(0xffFFFFFF),
                        fontColor: Color(0xff292D32),
                        image: "assets/sesam.png",
                        width: double.infinity,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 21),
                        child: Column(
                          children: [
                            ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Cheeseburger(food: details[index]);
                              },
                              separatorBuilder: (context, index) {
                                return SizedBox(height: 15);
                              },
                              itemCount: details.length,
                            ),
                            Row(
                              children: [
                                Image.asset("assets/sesame.png", width: 70),
                                TextWidget(
                                  title: "Sesame Seed Bun",
                                  color: Color(0xff292D32),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // SizedBox(height: 70),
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
    );
  }
}

class RowItem extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<Widget> widget;

  RowItem({required this.title, required this.subtitle, required this.widget});

  @override
  State<RowItem> createState() => _RowItemState();
}

class _RowItemState extends State<RowItem> {
  bool isOpened = false;
  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      onExpansionChanged: (value) {
        setState(() {
          isOpened = value;
        });
      },
      title: Container(
        height: 56,
        width: double.infinity,
        color: Color(0xffEFF2F5),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.title,
                  style: TextStyle(color: Colors.black),
                ),
              ),
              Text(widget.subtitle, style: TextStyle(color: Colors.green)),
              SizedBox(width: 12),
            ],
          ),
        ),
      ),
      trailing: Container(
        height: 24,
        width: 24,
        decoration: BoxDecoration(
          color: Color(0xffB3BFCB),
          borderRadius: BorderRadius.circular(100),
        ),
        child: isOpened
            ? Icon(Icons.remove, color: Color(0xFFFFFFFF))
            : Icon(Icons.add, color: Color(0xFFFFFFFF)),
      ),
      children: widget.widget,
    );
  }
}

class Circle_container extends StatelessWidget {
  final IconData icon;
  final Color colorcontainer;
  final Color iconcolor;
  const Circle_container({
    super.key,
    required this.colorcontainer,
    required this.icon,
    required this.iconcolor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      width: 24,
      decoration: BoxDecoration(
        color: colorcontainer,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Icon(icon, color: iconcolor),
    );
  }
}

class Container1 extends StatelessWidget {
  final Color border;
  final String image;
  final String Text;
  final Color fontColor;
  final double width;

  const Container1({
    super.key,
    required this.Text,
    required this.border,
    required this.fontColor,
    required this.image,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 21),
      width: width,
      height: 73,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: BoxBorder.all(color: border),
      ),
      child: Row(
        children: [
          Image.asset(image, width: 70),
          Expanded(
            child: TextWidget(title: Text, color: fontColor),
          ),
          TextWidget(title: "Edit", color: Colors.black),
          Icon(Icons.arrow_forward_ios),
        ],
      ),
    );
  }
}
