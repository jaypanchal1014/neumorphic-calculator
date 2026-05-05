import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_calculator/flutter_neumorphic_calculator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorExample(),
    );
  }
}

class CalculatorExample extends StatefulWidget {
  const CalculatorExample({super.key});

  @override
  State<CalculatorExample> createState() => _CalculatorExampleState();
}

class _CalculatorExampleState extends State<CalculatorExample> {
  final controller = CalculatorController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: NeumorphicCalculator(
            controller: controller,

            onResult: (value) {
              print("Result: $value");
            },

            buttons: [
              "C",
              "⌫",
              "%",
              "/",
              "7",
              "8",
              "9",
              "*",
              "4",
              "5",
              "6",
              "-",
              "1",
              "2",
              "3",
              "+",
              "0",
              ".",
              "=",
            ],

            showDisplay: true,

            enableHaptic: true,

            enableLongPressClear: true,

            operatorColor: Colors.orange,
            numberColor: Colors.white,
            mode: CalculatorMode.scientific, // future use
            autoTheme: true,
          ),
        ),
      ),
    );
  }
}
