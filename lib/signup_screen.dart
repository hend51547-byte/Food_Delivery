import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/login_screen.dart';
import 'package:food_delivery/phone_verification_screen.dart';
import 'package:food_delivery/widgets/bottn_nav_bar.dart';
import 'package:food_delivery/widgets/fields.dart';
import 'package:food_delivery/widgets/nav_bar.dart';
import 'package:food_delivery/widgets/register_by.dart';
import 'package:food_delivery/widgets/tel_fildes.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    context.locale;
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
                            currentIndex: 1,
                            onChanged: (int value) {
                              if (value == 0) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => LoginScreen(),
                                  ),
                                );
                              }
                            },
                          ),
                          SizedBox(height: 20),
                          Text(
                            "name_label_key".tr(),
                            style: TextStyle(fontSize: 17),
                          ),
                          SizedBox(height: 7),
                          Fields(
                            hinttext: "name_hint_key".tr(),
                            obscuretext: false,
                          ),
                          SizedBox(height: 25),
                          TelFields(),
                          SizedBox(height: 25),
                          Text(
                            "password_label_key".tr(),
                            style: TextStyle(fontSize: 17),
                          ),
                          SizedBox(height: 7),
                          Fields(
                            hinttext: "password_hint_key".tr(),
                            obscuretext: true,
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

                          SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () {
                              if (context.locale.languageCode == 'en') {
                                context.setLocale(Locale('ar'));
                              } else {
                                context.setLocale(Locale('en'));
                              }
                              print(context.locale.toString());
                            },
                            child: Text("change_language_key".tr()),
                          ),
                        ],
                      ),
                    ),
                  ),
                  BottonNavBar(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PhoneVerificationScreen(),
                        ),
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
