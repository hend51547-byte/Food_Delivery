import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/home_screen.dart';
import 'package:food_delivery/signup_screen.dart';
import 'package:food_delivery/widgets/bottn_nav_bar.dart';
import 'package:food_delivery/widgets/fields.dart';
import 'package:food_delivery/widgets/nav_bar.dart';
import 'package:food_delivery/widgets/register_by.dart';
import 'package:food_delivery/all_screens.dart/bottom_nav_bar_screen.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width
        .clamp(0.0, 600.0)
        .toDouble();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 600),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          SizedBox(height: 8),
                          Text(
                            "Welcome_key".tr(),
                            style: TextStyle(fontSize: 36, fontWeight: .w500),
                          ),
                          Text(
                              "Signup_login_key".tr(),
                            style: TextStyle(
                              fontSize: 17,
                              color: Color(0xff6A798A),
                            ),
                          ),
                          SizedBox(height: 15),
                          NavBar(
                            currentIndex: 0,
                            onChanged: (int value) {
                              if (value == 1) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignupScreen(),
                                  ),
                                );
                              }
                            },
                          ),
                          SizedBox(height: 20),
                          Text("email_label_key".tr(), style: TextStyle(fontSize: 17)),
                          SizedBox(height: 8),
                          Fields(
                            hinttext:  "email_hint_key".tr(),
                            obscuretext: false,
                          ),
                          SizedBox(height: 20),
                          Text("password_label_key".tr(), style: TextStyle(fontSize: 17)),
                          SizedBox(height: 8),
                          Fields(
                            hinttext: "password_hint_key".tr(),
                            obscuretext: true,
                          ),

                          TextButton(
                            onPressed: () {},
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                "forgot_password_key".tr(),
                                style: TextStyle(
                                  color: Color(0xff6A798A),
                                  decoration: TextDecoration.underline,
                                  decorationColor: Color(0xff6A798A),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 25),
                          Row(
                            children: [
                              Text(
                                "or_login_key".tr(),
                                style: TextStyle(
                                  fontSize: 17,
                                  color: Color(0xff6A798A),
                                ),
                              ),
                              SizedBox(width: 5),
                              Expanded(
                                child: Divider(color: Color(0xffD5DEE7)),
                              ),
                            ],
                          ),
                          SizedBox(height: 20),
                          Wrap(
                            spacing: 20,
                            runSpacing: 10,
                            children: [
                              RegisterBy(image: "assets/register/google.png"),
                              RegisterBy(image: "assets/register/appel.png"),
                              RegisterBy(image: "assets/register/facebook.png"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  BottonNavBar(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) =>const BottomNavBarScreen()),
                        (Route)=>false
                      );
                    },
                    width: width - 32,
                    text: "login_key".tr(),
                    nameicon: Icons.arrow_forward_ios,
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
