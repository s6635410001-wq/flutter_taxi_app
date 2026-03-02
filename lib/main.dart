import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'calculator_screen.dart';

void main() {
  runApp(const TaxiApp());
}

class TaxiApp extends StatelessWidget {
  const TaxiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Taxi App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Kanit', // หากติดตั้ง Font ภาษาไทย
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/calculator': (context) => const CalculatorScreen(),
      },
    );
  }
}
