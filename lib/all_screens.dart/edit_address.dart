import 'package:flutter/material.dart';
import 'package:food_delivery/all_screens.dart/change_location.dart';
import 'package:food_delivery/all_screens.dart/location.dart';
import 'package:food_delivery/custom_widgets.dart/long_container.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';
import 'package:food_delivery/home_screen.dart';

class EditAddress extends StatefulWidget {
  const EditAddress({super.key});

  @override
  State<EditAddress> createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {
  int selectedchip = 1;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    return SingleChildScrollView(
      child: Material(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: AlignmentGeometry.centerEnd,
              child: InkWell(


                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ChangeLocation();
                    },
                  ),
                ),
                child: Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xffEFF2F5),
                  ),
                
                  child: Icon(Icons.close),
                ),
              ),
            ),
            Row(
              children: [
                Icon(Icons.arrow_back),
                SizedBox(width: 4),
                InkWell(


                  child: InkWell(


                     onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ChangeLocation();
                    },
                  ),
                ),
                    child: TextWidget(
                      title: "Back",
                      color: Color(0xff292D32),
                      fontWeight: FontWeight(500),
                      fontsize: 14,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 19),
            TextWidget(
              title: "Edit Address",
              color: Color(0xff292D32),
              fontWeight: FontWeight(500),
              fontsize: 24,
            ),
            SizedBox(height: 10),
            Container(
              height: 193,
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
              ),
              child: SizedBox(
                height: 200,
                child: Stack(
                  children: [
                    Location(),
                    Positioned(
                      bottom: 0,
                      right: 150,
                      child: Center(
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Row(
                            children: [
                              Icon(Icons.pin),
                              SizedBox(width: 5),
                              TextWidget(
                                title: "Pin Location",
                                color: Color(0xff000000),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),
            TextWidget(
              title: "Apt / Suite / Floor",
              color: Color(0xff2D3943),
              fontWeight: FontWeight(400),
              fontsize: 14,
            ),

            SizedBox(height: 8),
            TextFormFeild(),
            SizedBox(height: 24),
            TextWidget(
              title: "Business / Building Name",
              color: Color(0xff2D3943),
              fontWeight: FontWeight(400),
              fontsize: 14,
            ),
            TextFormFeild(),
            Divider(color: Color(0xffD5DEE7), height: 21),
            TextWidget(
              title: "Delivery details",
              color: Color(0xff292D32),
              fontWeight: FontWeight(500),
              fontsize: 24,
            ),
            SizedBox(height: 18),

            
              
                   Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => setState(() {
                            selectedchip = 1;
                          }),
                        
                          child: Chip(
                            label: SizedBox(
                              width: double.infinity,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: TextWidget(
                                  title: "Leave at Doorstep",
                                  color: selectedchip == 1
                                      ? Color(0xffFFFFFF)
                                      : Color(0xff46505D),
                                ),
                              ),
                            ),
                            backgroundColor: selectedchip == 1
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
                            selectedchip = 2;
                          }),
                          child: Chip(
                            label: SizedBox(
                              width: double.infinity,
                              child: FittedBox(
                                
                                fit: BoxFit.scaleDown,
                                child: TextWidget(
                                  title: "In-Person Handoff",
                                  color: selectedchip == 2
                                      ? Color(0xffFFFFFF)
                                      : Color(0xff46505D),
                                ),
                              ),
                            ),
                            backgroundColor: selectedchip == 2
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
                            selectedchip = 3;
                          }),
                          child: Chip(
                            label: SizedBox(
                              width: double.infinity,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: TextWidget(
                                  title: "Meet Outside House",
                                  color: selectedchip == 3
                                      ? Color(0xffFFFFFF)
                                      : Color(0xff46505D),
                                ),
                              ),
                            ),
                            backgroundColor: selectedchip == 3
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
            
            

            SizedBox(height: 35),
            InkWell(

               onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return HomeScreen();
                    },
                  ),
                ),
              child: LongContainer(
                containerColor: Color(0xffF4739E),
                icon: Icons.check_circle,
                text: "Save and Use",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
