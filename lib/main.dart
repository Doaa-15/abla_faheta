import 'package:abla_faheta/core/feature/onboarding/views/onboarding_screen.dart' show OnboardingScreen;
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'أبله فاهيتا ',
      theme: ThemeData(fontFamily: 'Cairo'), // اختياري: استخدمي خط Cairo للمسة جمالية
      home: const OnboardingScreen(),
    );
  }
}