import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorController {
  final ValueNotifier<String> input = ValueNotifier("");
  final ValueNotifier<String> output = ValueNotifier("0");

  void onTap(String value) {
    // 🔄 CLEAR
    if (value == "C") {
      input.value = "";
      output.value = "0";
      return;
    }
    if (value == "%") {
  if (input.value.isNotEmpty) {
    double num = double.tryParse(input.value) ?? 0;
    output.value = (num / 100).toString();
  }
  return;
}

    // 🔙 BACKSPACE (IMPORTANT: early return)
    if (value == "⌫") {
      if (input.value.isNotEmpty) {
        input.value = input.value.substring(0, input.value.length - 1);
      }

      if (input.value.isEmpty) {
        output.value = "0";
      } else {
        output.value = input.value;
      }
      return; // 👈 VERY IMPORTANT (nai to niche add thai jashe)
    }

    // 🟰 EQUAL
    if (value == "=") {
      output.value = _evaluate(input.value);
      return;
    }

    // ❌ Prevent invalid symbols entering expression
    const operators = ["+", "-", "*", "/", "."];

    // 👉 Avoid multiple operators (like ++, **)
    if (operators.contains(value)) {
      if (input.value.isEmpty) return;

      String lastChar = input.value[input.value.length - 1];
      if (operators.contains(lastChar)) {
        // replace last operator instead of adding
        input.value = input.value.substring(0, input.value.length - 1) + value;
        output.value = input.value;
        return;
      }
    }

    // 👉 Normal input
    if (input.value == "0") {
      input.value = value;
    } else {
      input.value += value;
    }

    output.value = input.value;
  }

  String _evaluate(String exp) {
    try {
      Parser p = Parser();
      Expression expression = p.parse(exp);
      ContextModel cm = ContextModel();

      double eval = expression.evaluate(EvaluationType.REAL, cm);

      if (eval == eval.toInt()) {
        return eval.toInt().toString();
      }
      return eval.toString();
    } catch (e) {
      return "Error";
    }
  }
}
