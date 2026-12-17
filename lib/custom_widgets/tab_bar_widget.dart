import 'package:flutter/material.dart';

class TabBarWidget extends StatelessWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isMobile = constraints.maxWidth < 600;

        return Container(
          padding: EdgeInsets.only(top: 10),
          decoration: BoxDecoration(color: Color(0xffEFF2F5)),

          child: DefaultTabController(
            length: 3,
            child: TabBar(
              tabAlignment: isMobile?TabAlignment.start:TabAlignment.fill,
              dividerColor: Colors.transparent,
              isScrollable: isMobile,
              indicatorWeight: 5,
      
              indicator: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.black, width: 3),
                ),
              ),

              unselectedLabelColor: Color(0xffB3BFCB),
              unselectedLabelStyle: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight(400),
              ),
              labelStyle: TextStyle(fontSize: 17, fontWeight: FontWeight(500)),
              labelColor: Colors.black,

              tabs: [
                Tab(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 5),
                    child: Text("Breakfast Menu"),
                  ),
                ),

                Tab(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 5),
                    child: Text("Lunch & Dinner"),
                  ),
                ),

                Tab(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 5),
                    child: Text("Overnight Menu"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
