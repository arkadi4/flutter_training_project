import 'package:flutter/material.dart';
import 'package:home_page/home_page.dart';
import 'package:splash_screen/splash_screen.dart';

class SplashWrapper extends StatefulWidget {
  const SplashWrapper({super.key});

  @override
  State<SplashWrapper> createState() => _SplashWrapperState();
}

class _SplashWrapperState extends State<SplashWrapper> {
  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const HomePage(title: 'Home')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SplashScreen(onAnimationComplete: _navigateToHome);
  }
}