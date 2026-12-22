import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/screens/home/home_screen.dart';

void main() {
  runApp(const BazarchikApp());
}

class BazarchikApp extends StatelessWidget {
  const BazarchikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bazarchik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: AppColors.green,
        scaffoldBackgroundColor: AppColors.background,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColors.pink),
            borderRadius: BorderRadius.circular(18),
            ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: AppColors.pink,width: 2),
            ),
        )
      ),
      home: const HomeScreen(),
    );
  }
}
