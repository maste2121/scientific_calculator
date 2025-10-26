import 'package:flutter/material.dart';
import 'package:scientific_calculator/page/love_calculator_page.dart';
import 'package:scientific_calculator/page/mood_calculator_page.dart';

class FormulaGuidePage extends StatefulWidget {
  @override
  _FormulaGuidePageState createState() => _FormulaGuidePageState();
}

class _FormulaGuidePageState extends State<FormulaGuidePage> {
  // Store the currently expanded category
  String? expandedCategory;

  // Formula data with optional navigation actions
  final Map<String, List<Map<String, dynamic>>> formulaCategories = {
    'Algebra': [
      {'title': 'Quadratic Formula:\n  x = [-b ± √(b² - 4ac)] / 2a'},
      {'title': 'Difference of Squares:\n  a² - b² = (a - b)(a + b)'},
      {'title': 'Factoring Trinomials:\n  ax² + bx + c = (mx + n)(px + q)'},
      {'title': 'Completing the Square:\n  x² + bx = (x + b/2)² - (b/2)²'},
    ],
    'Geometry': [
      {'title': 'Area of Triangle:\n  A = 1/2 * b * h'},
      {'title': 'Area of Circle:\n  A = π * r²'},
      {'title': 'Circumference:\n  C = 2 * π * r'},
      {'title': 'Volume of Cylinder:\n  V = π * r² * h'},
      {'title': 'Pythagorean Theorem:\n  a² + b² = c²'},
    ],
    'Trigonometry': [
      {'title': 'Sine Rule:\n  a/sin A = b/sin B = c/sin C'},
      {'title': 'Cosine Rule:\n  c² = a² + b² - 2ab cos C'},
      {'title': 'Basic Identities:\n  sin²θ + cos²θ = 1'},
      {'title': 'tanθ = sinθ / cosθ'},
    ],
    'Physics': [
      {'title': 'Newton\'s Second Law:\n  F = m * a'},
      {'title': 'Gravitational Force:\n  F = G * (m1 * m2) / r²'},
      {'title': 'Kinetic Energy:\n  KE = 1/2 * m * v²'},
      {'title': 'Ohm\'s Law:\n  V = I * R'},
    ],
    'Chemistry': [
      {'title': 'Ideal Gas Law:\n  PV = nRT'},
      {'title': 'Molarity:\n  M = moles / liters'},
      {'title': 'Density:\n  D = mass / volume'},
      {'title': 'Empirical Formula:\n  simplest ratio of atoms'},
    ],
    'Fun': [
      {
        'title': '❤️ Love Calculator:\n  Calculates love compatibility.',
        'onTap': (BuildContext context) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoveCalculatorPage()),
          );
        },
      },
      {
        'title': '😊 Mood Calculator:\n  Detect your current mood.',
        'onTap': (BuildContext context) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MoodCalculatorPage()),
          );
        },
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('📚 Formula Guide')),
      body: ListView(
        children:
            formulaCategories.entries.map((entry) {
              final category = entry.key;
              final formulas = entry.value;

              return ExpansionTile(
                key: PageStorageKey<String>(category),
                title: Text(
                  category,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                initiallyExpanded: expandedCategory == category,
                onExpansionChanged: (expanded) {
                  setState(() {
                    expandedCategory = expanded ? category : null;
                  });
                },
                children:
                    formulas.map((formula) {
                      return ListTile(
                        title: Text(formula['title']),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 5,
                        ),
                        onTap:
                            formula['onTap'] != null
                                ? () => formula['onTap']!(context)
                                : null,
                      );
                    }).toList(),
              );
            }).toList(),
      ),
    );
  }
}
