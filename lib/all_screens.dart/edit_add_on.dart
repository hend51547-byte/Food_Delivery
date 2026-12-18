import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/drink_type.dart';
import 'package:food_delivery/custom_widgets.dart/long_container.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class EditAddOn extends StatefulWidget {
  final int? initialSelection;
  const EditAddOn({super.key, this.initialSelection});

  @override
  State<EditAddOn> createState() => _EditAddOnState();
}

class _EditAddOnState extends State<EditAddOn> {
  int? selectedvalue;

  @override
  void initState() {
    super.initState();
    selectedvalue = widget.initialSelection;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: Row(
                  children: [
                    SizedBox(height: 12),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.arrow_back),
                    ),
                    TextWidget(
                      title: "Western BBQ ... Meal",
                      color: Color(0xff292D32),
                      fontWeight: FontWeight(500),
                      fontsize: 14,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 21),
              Container(
                height: 81,
                color: Color(0xffEFF2F5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: ListTile(
                        title: TextWidget(
                          title: "Drinks",
                          color: Color(0xff292D32),
                          fontWeight: FontWeight(400),
                          fontsize: 21,
                        ),
                        subtitle: TextWidget(
                          title: "Edit Juice",
                          color: Color(0xff6A798A),
                          fontWeight: FontWeight(400),
                          fontsize: 17,
                        ),
                      ),
                    ),
                    TextWidget(
                      title: "REQUIRED",
                      color: Color(0xff28B996),
                      fontWeight: FontWeight(500),
                      fontsize: 12,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 29),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21),
                child: RadioGroup(
                  groupValue: selectedvalue,
                  onChanged: (value) => setState(() {
                    selectedvalue=value;
                  }),
                  child: Column(
                    children: [
                      DrinkType(
                        image: "assets/punch juice.png",
                        title: "Fruit Punch Juice",
                        num: 1,
                      ),
                      SizedBox(height: 27.5),
                      DrinkType(
                        image: "assets/orange huice.png",
                        title: "Orange Juice",
                        num: 2,
                      ),
                      SizedBox(height: 27.5),
                      DrinkType(
                        image: "assets/Ginger huice.png",
                        title: "Ginger Shot Juice",
                        num: 3,
                      ),
                      SizedBox(height: 27.5),
                      DrinkType(
                        image: "assets/sweet Guva juice.png",
                        title: "Sweet Guava Juice",
                        num: 4,
                      ),
                      SizedBox(height: 27.5),
                      DrinkType(
                        image: "assets/tang juice.png",
                        title: "Tangy Tomato Juice",
                        num: 5,
                      ),
                      SizedBox(height: 160),
                      GestureDetector(
                        onTap: () => Navigator.pop(context, selectedvalue),
                        child: LongContainer(
                          containerColor: Color(0xff292D32),
                          icon: Icons.check_circle,
                          text: "Save",
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
