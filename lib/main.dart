import 'package:flutter/material.dart';
import 'screens/explore_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Explore Ecuador',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFFFD27B),
        scaffoldBackgroundColor: const Color(0xFF151121),
        useMaterial3: true,
      ),
      home: const ExploreScreen(),
    );
  }
}
