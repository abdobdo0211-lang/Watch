import 'package:flutter/material.dart';
import 'package:popp/IN/signup_view.dart';
import 'package:popp/Screens/card.dart';
import 'package:popp/Screens/home.dart';
import 'package:popp/Screens/names.dart';
import 'package:popp/Screens/root.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       home: Root(),
       debugShowCheckedModeBanner: false,
    );
  }
}
