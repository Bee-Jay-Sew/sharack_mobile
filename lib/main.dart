import 'package:flutter/material.dart';
import 'package:sharack_mobile/1_splash.dart';
//import '1_splash.dart';

void main() {
  runApp(const SharackApp());
}

class SharackApp extends StatelessWidget {
  const SharackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sharack - Delivery Management',
      debugShowCheckedModeBanner: false, // Removes debug banner
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter', 
      ),
      home: SplashScreen(), // Start with the splash screen
      routes: {
        'splash' : (context) => const SplashScreen(),
      }
    );
  }
}
