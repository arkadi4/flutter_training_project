import 'package:flutter/material.dart';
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
      debugShowCheckedModeBanner: false,
    );
  }

}
