import 'dart:math';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart' hide Interval;

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  String _input = '';
  String _hasil = '0';

  final List<String> _tombol = [
    '7', '8', '9', '÷',
    '4', '5', '6', '×',
    '1', '2', '3', '-',
    '0', '.', 'C', '+',
    '√', 'x²', '=',
  ];

  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        _input = '';
        _hasil = '0';
      } else if (value == '=') {
        _hitungHasil();
      } else if (value == '√') {
        try {
          double val = double.parse(_input);
          _hasil = sqrt(val).toStringAsFixed(2);
          _input = '√($val)';
        } catch (_) {
          _hasil = 'Error';
        }
      } else if (value == 'x²') {
        try {
          double val = double.parse(_input);
          _hasil = pow(val, 2).toStringAsFixed(2);
          _input = '($val)²';
        } catch (_) {
          _hasil = 'Error';
        }
      } else {
        _input += value;
      }
    });
  }

  void _hitungHasil() {
    String ekspresi = _input.replaceAll('×', '*').replaceAll('÷', '/');
    try {
      Parser p = Parser();
      Expression exp = p.parse(ekspresi);
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);

      setState(() {
        _hasil = eval % 1 == 0 ? eval.toInt().toString() : eval.toStringAsFixed(2);
      });
    } catch (e) {
      setState(() {
        _hasil = 'Error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff89f7fe), Color(0xff66a6ff)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.all(20),
                  alignment: Alignment.bottomRight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(_input,
                          style: const TextStyle(
                              fontSize: 28, color: Colors.white70)),
                      const SizedBox(height: 8),
                      Text(_hasil,
                          style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: GridView.builder(
                    itemCount: _tombol.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10),
                    itemBuilder: (context, index) {
                      final t = _tombol[index];
                      return ElevatedButton(
                        onPressed: () => _onButtonPressed(t),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _warnaTombol(t),
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(18),
                        ),
                        child: Text(
                          t,
                          style: const TextStyle(
                              fontSize: 22, color: Colors.white),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _warnaTombol(String t) {
    if (t == 'C') return Colors.redAccent;
    if (t == '=') return Colors.green;
    if (['+', '-', '×', '÷'].contains(t)) return Colors.blueAccent;
    if (['√', 'x²'].contains(t)) return Colors.deepPurple;
    return Colors.blueGrey;
  }
}
