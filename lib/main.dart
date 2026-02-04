import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'view/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Instagram Reels Concept',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      defaultTransition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 500),
    );
  }
}
