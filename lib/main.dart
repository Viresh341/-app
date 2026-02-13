import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const PrayanaApp());
}

class PrayanaApp extends StatelessWidget {
  const PrayanaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ಪ್ರಯಾಣ',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const LoginScreen(),
    );
  }
}
