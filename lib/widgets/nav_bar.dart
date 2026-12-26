import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.currentIndex,
    required this.onChanged,
  });

  final int currentIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return AnimatedToggleSwitch<int>.size(
      height: 55,
      borderWidth: 8,
      indicatorSize: Size.fromWidth(((constraints.maxWidth - 40) / 2).clamp(40.0, 150.0).toDouble()),
      animationDuration: Duration(milliseconds: 100),

      style: ToggleStyle(
        backgroundColor: Color(0xffFCE8EF),
        indicatorColor: Color(0xffED719B),
        borderColor: Colors.transparent,
        borderRadius: BorderRadius.circular(30),
        indicatorBorderRadius: BorderRadius.circular(30),
      ),

      current: currentIndex,
      values: [0, 1],
      onChanged: onChanged,

      iconBuilder: (value) {
        return Text(
          value == 0 ? "login_key".tr() : "signup_key".tr(),
          style: TextStyle(
            color: currentIndex == value
                ? Colors.white
                : Colors.pink,
            fontWeight: FontWeight.w500,
          ),
        );
      },
    );
    });
  }
}