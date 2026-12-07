import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Nurul',
      theme: ThemeData.dark(),
      home: const WelcomePage(),
    );
  }
}

// HALAMAN PEMBUKA
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF10121B),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.calculate_rounded,
                size: 100,
                color: Colors.deepPurpleAccent,
              ),
              const SizedBox(height: 25),

              const Text(
                'KALKULATOR',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'APLIKASI KALKULATOR',
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.deepPurpleAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Nama: Nurul Azisah Syahrani Amir',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 12),

              const Text(
                'NIM: D0426014',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 12),

              const Text(
                'Mata Kuliah: Pemrograman Dasar',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),

              const SizedBox(height: 45),

              SizedBox(
                width: 220,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const CalculatorPage(),
                      ),
                    );
                  },
                  child: const Text(
                    'MULAI KALKULATOR',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'Project Akhir UAS',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// HALAMAN KALKULATOR
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() =>
      _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = '0';

  double? firstNumber;
  String? operator;

  bool newInput = true;

  void inputNumber(String number) {
    setState(() {
      if (display == 'Error') {
        display = '0';
        newInput = true;
      }

      if (newInput) {
        display = number;
        newInput = false;
      } else if (display == '0') {
        display = number;
      } else {
        display += number;
      }
    });
  }

  void inputDecimal() {
    setState(() {
      if (display == 'Error' || newInput) {
        display = '0.';
        newInput = false;
      } else if (!display.contains('.')) {
        display += '.';
      }
    });
  }

  void chooseOperator(String op) {
    double? current = double.tryParse(display);

    if (current == null) return;

    if (firstNumber != null &&
        operator != null &&
        !newInput) {
      calculate();
      current = double.tryParse(display);
      if (current == null) return;
    }

    setState(() {
      firstNumber = current;
      operator = op;
      newInput = true;
    });
  }

  String formatNumber(double number) {
    if (number == number.roundToDouble()) {
      return number.toInt().toString();
    }

    return number.toStringAsFixed(8)
        .replaceAll(RegExp(r'0+$'), '')
        .replaceAll(RegExp(r'\.$'), '');
  }

  void calculate() {
    double? secondNumber = double.tryParse(display);

    if (firstNumber == null ||
        secondNumber == null ||
        operator == null) {
      return;
    }

    double result;

    switch (operator) {
      case '+':
        result = firstNumber! + secondNumber;
        break;

      case '−':
        result = firstNumber! - secondNumber;
        break;

      case '×':
        result = firstNumber! * secondNumber;
        break;

      case '÷':
        if (secondNumber == 0) {
          setState(() {
            display = 'Error';
            firstNumber = null;
            operator = null;
            newInput = true;
          });
          return;
        }
        result = firstNumber! / secondNumber;
        break;

      default:
        return;
    }

    setState(() {
      display = formatNumber(result);
      firstNumber = null;
      operator = null;
      newInput = true;
    });
  }

  void clearAll() {
    setState(() {
      display = '0';
      firstNumber = null;
      operator = null;
      newInput = true;
    });
  }

  void deleteNumber() {
    setState(() {
      if (display == 'Error') {
        display = '0';
      } else if (!newInput) {
        if (display.length > 1) {
          display = display.substring(
            0,
            display.length - 1,
          );
        } else {
          display = '0';
        }
      }

      newInput = false;
    });
  }

  void buttonPressed(String value) {
    if (value == 'AC') {
      clearAll();
    } else if (value == '⌫') {
      deleteNumber();
    } else if (value == '.') {
      inputDecimal();
    } else if (value == '=') {
      calculate();
    } else if (['+', '−', '×', '÷'].contains(value)) {
      chooseOperator(value);
    } else {
      inputNumber(value);
    }
  }

  Widget calculatorButton(
    String value, {
    Color color = const Color(0xFF25283A),
    Color textColor = Colors.white,
  }) {
    return ElevatedButton(
      onPressed: () => buttonPressed(value),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      child: Text(
        value,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF10121B),

      appBar: AppBar(
        title: const Text('Kalkulator'),
        backgroundColor: const Color(0xFF10121B),
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            const Spacer(),

            // LAYAR HASIL
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              alignment: Alignment.centerRight,
              child: Text(
                display,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // TOMBOL KALKULATOR
            Expanded(
              flex: 4,
              child: GridView.count(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.15,
                physics:
                    const NeverScrollableScrollPhysics(),

                children: [
                  calculatorButton(
                    'AC',
                    color: Colors.redAccent,
                  ),
                  calculatorButton('⌫'),
                  calculatorButton(
                    '÷',
                    color: Colors.deepPurpleAccent,
                  ),
                  calculatorButton(
                    '×',
                    color: Colors.deepPurpleAccent,
                  ),

                  calculatorButton('7'),
                  calculatorButton('8'),
                  calculatorButton('9'),
                  calculatorButton(
                    '−',
                    color: Colors.deepPurpleAccent,
                  ),

                  calculatorButton('4'),
                  calculatorButton('5'),
                  calculatorButton('6'),
                  calculatorButton(
                    '+',
                    color: Colors.deepPurpleAccent,
                  ),

                  calculatorButton('1'),
                  calculatorButton('2'),
                  calculatorButton('3'),
                  calculatorButton(
                    '=',
                    color: Colors.green,
                  ),

                  calculatorButton('0'),
                  calculatorButton('.'),
                ],
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Dibuat oleh Nurul Azisah Syahrani Amir',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
