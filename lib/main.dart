

import 'package:flutter/material.dart';
import 'GalacticOrbitalCarousel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '3D YouTube Player',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home:  GalacticOrbitalCarousel(),
    );
  }
}

