import 'package:flutter/material.dart';
import 'package:flutter_furniture_app/screens/home_screen.dart';
import 'package:hexcolor/hexcolor.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Furniture App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: HexColor("#457b9d")),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}