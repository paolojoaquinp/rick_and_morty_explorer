import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rick and Morty Explorer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary400),
        scaffoldBackgroundColor: AppColors.neutral0,
        fontFamily: 'SF Pro Text',
      ),
      home: const HomeScreen(),
    );
  }
}
