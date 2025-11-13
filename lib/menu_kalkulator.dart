import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class KalkulatorPage extends StatefulWidget {
  @override
  _KalkulatorPageState createState() => _KalkulatorPageState();
}

class _KalkulatorPageState extends State<KalkulatorPage> {
  String _input = "0";

  void _onPressed(String value) {
    setState(() {
      if (value == "AC") {
        _input = "0";
      } else if (value == "⌫") {
        _input = _input.length > 1
            ? _input.substring(0, _input.length - 1)
            : "0";
      } else if (value == "=") {
        try {
          _input = _hitung(_input);
        } catch (e) {
          _input = "Error";
        }
      } else {
        if (_input == "0") _input = "";
        _input += value;
      }
    });
  }

  String _hitung(String ekspresi) {
    try {
      ekspresi = ekspresi.replaceAll('×', '*').replaceAll('÷', '/');
      Parser p = Parser();
      Expression exp = p.parse(ekspresi);
      ContextModel cm = ContextModel();
      double hasil = exp.evaluate(EvaluationType.REAL, cm);
      if (hasil % 1 == 0) return hasil.toInt().toString();
      return hasil.toStringAsFixed(4);
    } catch (e) {
      return "Error";
    }
  }

  double _evaluate(String exp) => 0;

  @override
  Widget build(BuildContext context) {
    final List<String> tombol = [
      '2nd',
      'deg',
      'sin',
      'cos',
      'tan',
      'xʸ',
      'lg',
      'ln',
      '(',
      ')',
      '√x',
      'AC',
      '⌫',
      '%',
      '÷',
      'x!',
      '7',
      '8',
      '9',
      '×',
      '1/x',
      '4',
      '5',
      '6',
      '-',
      'π',
      '1',
      '2',
      '3',
      '+',
      'ⁿ√x',
      'e',
      '0',
      ',',
      '=',
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              alignment: Alignment.centerRight,
              padding: EdgeInsets.all(24),
              child: Text(
                _input,
                style: TextStyle(color: Colors.white, fontSize: 48),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(12),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: tombol.length,
                itemBuilder: (context, index) {
                  final btn = tombol[index];
                  final isOperator = [
                    '+',
                    '-',
                    '×',
                    '÷',
                    '=',
                    '%',
                  ].contains(btn);
                  final isFunction = [
                    'sin',
                    'cos',
                    'tan',
                    'ln',
                    'lg',
                    'xʸ',
                    '√x',
                    'π',
                    'e',
                    'x!',
                    '1/x',
                    'ⁿ√x',
                  ].contains(btn);

                  Color bgColor = isOperator
                      ? Colors.orange
                      : isFunction
                      ? Colors.grey[800]!
                      : Colors.grey[850]!;
                  Color textColor = isOperator ? Colors.white : Colors.white;

                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: bgColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () => _onPressed(btn),
                    child: Text(
                      btn,
                      style: TextStyle(
                        fontSize: 18,
                        color: textColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
