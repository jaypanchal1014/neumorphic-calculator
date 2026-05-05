import 'package:flutter/material.dart';

class NeumorphicCalculatorTheme {
  final Color backgroundColor;
  final Color lightShadow;
  final Color darkShadow;
  final double borderRadius;
  final double depth;
  final TextStyle buttonTextStyle;
  final TextStyle displayTextStyle;
  final TextStyle inputTextStyle;

  const NeumorphicCalculatorTheme({
    this.backgroundColor = const Color(0xFFE0E0E0),
    this.lightShadow = Colors.white,
    this.darkShadow = Colors.black26,
    this.borderRadius = 12,
    this.depth = 6,
    this.buttonTextStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    this.displayTextStyle = const TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
    this.inputTextStyle = const TextStyle(
      fontSize: 20,
      color: Colors.black54,
    ),
  });

  // 🌙 DARK THEME
  factory NeumorphicCalculatorTheme.dark() {
    return const NeumorphicCalculatorTheme(
      backgroundColor: Color(0xFF2E2E2E),
      lightShadow: Color(0xFF3A3A3A),
      darkShadow: Colors.black,
      buttonTextStyle: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white, // 👈 white text
      ),
      displayTextStyle: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white, // 👈 white output
      ),
      inputTextStyle: TextStyle(
        fontSize: 20,
        color: Colors.white70, // 👈 light white input
      ),
    );
  }
}