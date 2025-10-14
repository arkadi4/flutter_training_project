import 'package:book_service/book_service_screen.dart';
import 'package:flutter/material.dart';
import 'package:home_page/home_screen.dart';
import 'package:splash_screen/splash_screen.dart';

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Moving Splash Screen',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/': (context) => SplashScreen(),
        '/home': (context) => HomeScreen(),
        '/book_service': (context) => BookServiceScreen(),
      },
      initialRoute: '/book_service',
      debugShowCheckedModeBanner: false,
    );
  }

}
