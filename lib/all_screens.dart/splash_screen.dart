import 'package:flutter/material.dart';
import 'package:food_delivery/onborder_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    nextPage();
    super.initState();
  }


   void nextPage() {
    Future.delayed(Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) {
            return OnborderScreen();
          },
        ),
        
      );
    });
  }
    @override
    Widget build(BuildContext context) {
      double width = MediaQuery.sizeOf(context).width;
      double heigth = MediaQuery.sizeOf(context).height;
      return Container(
        width: width,
        height: heigth,
        child: Image.asset("assets/splash.png", fit: BoxFit.fill),
      );
    }
  }

