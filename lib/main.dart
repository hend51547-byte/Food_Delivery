import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:food_delivery/all_screens.dart/food_delivery.dart';
import 'package:food_delivery/signup_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations', // <-- change the path of the translation files 
      fallbackLocale: Locale('en'),
      child: FoodDelivery()
    ),
  );
}

class FoodDelivery extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: SignupScreen()
    );
  }
}