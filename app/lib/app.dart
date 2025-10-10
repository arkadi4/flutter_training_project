import 'package:flutter/material.dart';
import 'package:home_page/home_page.dart';
import 'package:splash_screen/splash_screen.dart';
import 'package:splash_screen/splash_wrapper.dart';

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moving Splash Screen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SplashWrapper(),
      // home: SplashScreen(
      //   onAnimationComplete: () {
      //     // This will be called when splash animation completes
      //     Navigator.of(context).pushReplacement(
      //       MaterialPageRoute(builder: (context) => HomePage(title: 'Home')),
      //     );
      //   },
      // ),
      debugShowCheckedModeBanner: false,
    );
  }

}
