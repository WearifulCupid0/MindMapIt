import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const MindMapItApp());
}

class MindMapItApp extends StatelessWidget {
  const MindMapItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindMapIt',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF7C3AED),
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
