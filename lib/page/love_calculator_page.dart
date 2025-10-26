// LOVE CALCULATOR PAGE
import 'package:flutter/material.dart';

class LoveCalculatorPage extends StatefulWidget {
  @override
  _LoveCalculatorPageState createState() => _LoveCalculatorPageState();
}

class _LoveCalculatorPageState extends State<LoveCalculatorPage> {
  TextEditingController name1 = TextEditingController();
  TextEditingController name2 = TextEditingController();
  int loveScore = 0;
  void calculateLove() {
    String combined = (name1.text + name2.text).toLowerCase();
    int score = 0;
    for (var letter in ['l', 'o', 'v', 'e']) {
      score += combined.split(letter).length - 1;
    }

    setState(() {
      loveScore = (score * 25) % 101;
    });
  }

  @override
  Widget build(BuildContext context) {
    final sw = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(title: Text('Love Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            children: [
              Center(
                child: TextField(
                  controller: name1,
                  decoration: InputDecoration(labelText: 'Your Name'),
                ),
              ),
              SizedBox(height: 16),
              Center(
                child: TextField(
                  controller: name2,
                  decoration: InputDecoration(labelText: 'Your\'s Love'),
                ),
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: calculateLove,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(sw * 0.05),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                child: Text('Calculate ❤️', style: TextStyle(fontSize: 18)),
              ),
              SizedBox(height: 30),
              Text(
                'Love Score: $loveScore%',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.pinkAccent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
