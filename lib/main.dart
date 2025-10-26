import 'package:flutter/material.dart';
import 'package:scientific_calculator/page/calculator_page.dart';

void main() {
  runApp(ScientificCalculator());
}

class ScientificCalculator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scientific Calculator',
      theme: ThemeData.dark(),
      home: CalculatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
