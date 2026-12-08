import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const AirQualityApp());

class AirQualityApp extends StatelessWidget {
  const AirQualityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Air Quality Monitor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1D5C73))),
      home: const HomeScreen(),
    );
  }
}
