import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:scientific_calculator/page/formulas_page.dart';

class CalculatorPage extends StatefulWidget {
  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String input = '';
  String result = '';
  List<String> history = [];

  final List<String> buttons = [
    'sin',
    'cos',
    'tan',
    '√',
    'log',
    'ln',
    '(',
    ')',
    '7',
    '8',
    '9',
    '/',
    '4',
    '5',
    '6',
    '*',
    '1',
    '2',
    '3',
    '-',
    '0',
    '.',
    '=',
    '+',
    'C',
    'Dec',
  ];

  bool isLastOperator() {
    if (input.isEmpty) return false;
    String lastChar = input[input.length - 1];
    return ['+', '-', '*', '/'].contains(lastChar);
  }

  void buttonPressed(String text) {
    setState(() {
      if (text == 'C') {
        input = '';
        result = '';
      } else if (text == '=') {
        try {
          String finalInput = input
              .replaceAll('√', 'sqrt')
              .replaceAll('ln', 'log')
              .replaceAll('log10', 'log'); // optional, ensure base-10 handled
          Parser p = Parser();
          Expression exp = p.parse(finalInput);
          ContextModel cm = ContextModel();
          double eval = exp.evaluate(EvaluationType.REAL, cm);
          result = eval.toString();
          history.add('$input = $result');
          input = result; // make result new input
        } catch (e) {
          result = 'Error';
        }
      } else if (text == 'Dec') {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
        result = input;
      } else {
        if (isLastOperator() && ['+', '-', '*', '/'].contains(text)) {
          input = input.substring(0, input.length - 1) + text;
        } else {
          input += text;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final buttonWidth =
        screenWidth / (isPortrait ? 4 : 6) - (screenWidth * 0.06);
    final buttonHeight = screenHeight * 0.073;

    final inputFontSize = screenWidth * 0.04;
    final resultFontSize = screenWidth * 0.042;
    final verticalSpacing = screenHeight * 0.01;
    final horizontalPadding = screenWidth * 0.05;

    return Scaffold(
      appBar: AppBar(title: Text('Scientific Calculator')),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Center(
                child: Text(
                  'Calculation History',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
            Expanded(
              child:
                  history.isEmpty
                      ? Center(child: Text('No history yet.'))
                      : ListView.builder(
                        itemCount: history.length,
                        itemBuilder: (context, index) {
                          return ListTile(title: Text(history[index]));
                        },
                      ),
            ),

            ListTile(
              leading: Icon(Icons.menu_book),
              title: Text('Formula Guide'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => FormulaGuidePage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.delete),
              title: Text('Clear History'),
              onTap: () {
                setState(() {
                  history.clear();
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              height: screenHeight * 0.44,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              alignment: Alignment.centerRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Text(
                      input,
                      style: TextStyle(fontSize: inputFontSize),
                    ),
                  ),
                  SizedBox(height: verticalSpacing),
                  Text(
                    result,
                    style: TextStyle(
                      fontSize: resultFontSize,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Divider(),
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children:
                    buttons.map((btn) {
                      return SizedBox(
                        width: buttonWidth,
                        height: buttonHeight,
                        child: ElevatedButton(
                          onPressed: () => buttonPressed(btn),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                screenWidth * 0.08,
                              ),
                            ),
                          ),
                          child: Text(btn, style: TextStyle(fontSize: 18)),
                        ),
                      );
                    }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
