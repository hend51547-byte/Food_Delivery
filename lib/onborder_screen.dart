import 'package:flutter/material.dart';
import 'package:food_delivery/data/onborder_data.dart';
import 'package:food_delivery/login_screen.dart';
import 'package:food_delivery/widgets/onborder.dart';

class OnborderScreen extends StatefulWidget {
  const OnborderScreen({super.key});

  @override
  State<OnborderScreen> createState() => _OnborderScreenState();
}

class _OnborderScreenState extends State<OnborderScreen> {
  final PageController controller = PageController();
  int current = 0;

  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 600),
            child: PageView.builder(
              controller: controller,
              onPageChanged: (value) {
                setState(() {
                  current = value;
                });
              },
              itemCount: data.length,
              itemBuilder: (context, index) {
                return Onborder(
                  onborder: data[index],
                  cr_index: current,
                  onNext: () {
                    if (index == data.length - 1) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                        (Route) => false,
                      );
                    } else {
                      controller.nextPage(
                        duration: Duration(milliseconds: 100),
                        curve: Curves.easeIn,
                      );
                    }
                  },
                  onSkip: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                      (Route) => false,
                    );
                    // controller.animateToPage(
                    //   data.length - 1,
                    //   duration: Duration(milliseconds: 300),
                    //   curve: Curves.easeIn,
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
