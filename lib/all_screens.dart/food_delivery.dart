// // ignore: deprecated_member_use
// import 'package:flutter/material.dart';
// import 'package:food_delivery/all_screens.dart/splash_screen.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:food_delivery/signup_screen.dart';

// class FoodDelivery extends StatelessWidget {
//   const FoodDelivery({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return EasyLocalization(
//        supportedLocales: [Locale('en'), Locale('ar')],
//       path: 'assets/translations', // <-- change the path of the translation files 
//       fallbackLocale: Locale('en'),
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
      
//         theme: ThemeData(scaffoldBackgroundColor: Colors.white),
//          localizationsDelegates: context.localizationDelegates,
//         supportedLocales: context.supportedLocales,
//         locale: context.locale,
      
//         home: SignupScreen(),
//       ),
//     );
//   }
// }
