import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/edit_address.dart';
import 'package:food_delivery/custom_widgets.dart/long_container.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class ChangeLocation extends StatefulWidget {
  const ChangeLocation({super.key});

  @override
  State<ChangeLocation> createState() => _ChangeLocationState();
}

class _ChangeLocationState extends State<ChangeLocation> {
  int selectedchip = 1;
  @override
  Widget build(BuildContext context) {
    double hight = MediaQuery.sizeOf(context).height;
    double width = MediaQuery.sizeOf(context).width;
    print(hight);

    Widget sheetContent(BuildContext context) {


      
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
        child: SingleChildScrollView(
          child: Container(
            height: 790,
            decoration: BoxDecoration(color: Color(0xffffffff),borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 29),
                Align(
                  alignment: AlignmentGeometry.centerEnd,
                  child: Container(
                    width: 43,
                    height: 43,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Color(0xffD5DEE7),
                    ),
            
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Icon(Icons.close),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      isScrollControlled: true,
                      constraints: BoxConstraints(maxHeight: 790),
                      context: context,
                      builder: (context) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 21,
                            vertical: 10,
                          ),
                          child: EditAddress(),
                        );
                      },
                    );
                  },
                  child: TextWidget(
                    title: "Edit Address",
                    color: Color(0xff292D32),
                    fontWeight: FontWeight(500),
                    fontsize: 24,
                  ),
                ),
                SizedBox(height: 8),
                TextFormField(
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xffD5DEE7),
                    prefixIcon: Icon(Icons.search, color: Color(0xff45B8E9)),
                    hintText: "Look for an Address",
                    hintStyle: TextStyle(
                      color: Color(0xffB3BFCB),
                      fontSize: 17,
                      fontWeight: FontWeight(400),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(17),
                      borderSide: BorderSide(color: Color(0xff45B8E9)),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                TextWidget(
                  title: "Saved Locations",
                  color: Color(0xff292D32),
                  fontWeight: FontWeight(500),
                  fontsize: 21,
                ),
                SizedBox(height: 21),
                InkWell(
                  onTap: () {
                    Navigator.pop(
                      context,
                      "34, George Avenue, Brampton, ON L6T 8H6",
                    );
                  },
                  child: Rowaddress(
                    icon: Icons.home,
                    title: "34, George Avenue, Brampton,\nON L6T 8H6",
                  ),
                ),
                Divider(height: 30, color: Color(0xffD5DEE7)),
                InkWell(
                  onTap: () {
                    Navigator.pop(context, "31244, King Street, Toronto, ON");
                  },
                  child: Rowaddress(
                    icon: Icons.analytics,
                    title: "31244, King Street, Toronto, ON",
                  ),
                ),
                Divider(height: 30, color: Color(0xffD5DEE7)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextWidget(
                      title: "Recents",
                      color: Color(0xff292D32),
                      fontsize: 21,
                      fontWeight: FontWeight(500),
                    ),
                    TextWidget(
                      title: "CLEAR ALL",
                      color: Color(0xffE47070),
                      fontWeight: FontWeight(500),
                      fontsize: 12,
                    ),
                  ],
                ),
                SizedBox(height: 35),
                InkWell(
                  onTap: () {
                    Navigator.pop(context, "56, George Avenue, Brampton, ON");
                  },
                  child: Rowaddress(
                    icon: Icons.location_on_rounded,
                    title: "56, George Avenue, Brampton, ON",
                  ),
                ),
                Divider(height: 30, color: Color(0xffD5DEE7)),
                SizedBox(height: 180),
                InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      isScrollControlled: true,
                      constraints: BoxConstraints(maxHeight: 790),
                      context: context,
                      builder: (context) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 21,
                            vertical: 10,
                          ),
                          child: EditAddress(),
                        );
                      },
                    );
                  },
                  child: LongContainer(
                    containerColor: Color(0xff45B8E9),
                    icon: Icons.check_circle,
                    text: "Use Current Location",
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(body: SafeArea(child: sheetContent(context)));
  }
}

class TextFormFeild extends StatelessWidget {
  const TextFormFeild({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        filled: true,
        fillColor: Color(0xffEFF2F5),

        hintText: "Type Something Here",
        hintStyle: TextStyle(
          color: Color(0xffB3BFCB),
          fontSize: 17,
          fontWeight: FontWeight(400),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: BorderSide(color: Color(0xffF4739E)),
        ),
      ),
    );
  }
}

class Rowaddress extends StatelessWidget {
  final IconData icon;
  final String title;
  const Rowaddress({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context, title),
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: 15),
          TextWidget(title: title, color: Color(0xff292D32), fontsize: 17),
        ],
      ),
    );
  }
}