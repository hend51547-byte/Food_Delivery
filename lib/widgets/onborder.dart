import 'package:flutter/material.dart';
import 'package:food_delivery/data/onborder_data.dart';
import 'package:food_delivery/model/onbordermodel.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onborder extends StatelessWidget {
  const Onborder({
    super.key,
    required this.onborder,
    required this.cr_index,
    required this.onNext,
    required this.onSkip,
  });

  final onbordermodel onborder;
  final int cr_index;
  final VoidCallback onNext;
  final VoidCallback onSkip;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = constraints.maxWidth;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: (constraints.maxHeight * 0.48)
                      .clamp(120.0, 450.0)
                      .toDouble(),
                  child: Image.asset(
                    onborder.image,
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                ),

                Align(
                  alignment: Alignment.topLeft,
                  child: AnimatedSmoothIndicator(
                    activeIndex: cr_index,
                    count: data.length,
                    effect: WormEffect(
                      dotHeight: 8,
                      dotWidth: 8,
                      spacing: 6,
                      activeDotColor: Colors.orange,
                      dotColor: Colors.grey.shade300,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  onborder.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: (width * 0.07).clamp(20.0, 36.0).toDouble(),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  onborder.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: (width * 0.04).clamp(14.0, 18.0).toDouble(),
                    color: Color(0xff6A798A),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: onSkip,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Text(
                                "Skip",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: .w500,
                                  color: Color(0xff46505D),
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: Color(0xff46505D),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff45B8E9),
                        ),
                        onPressed: onNext,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisAlignment: .center,
                            children: [
                              Text(
                                cr_index == data.length - 1
                                    ? "Continue"
                                    : "Next",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: .w500,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
