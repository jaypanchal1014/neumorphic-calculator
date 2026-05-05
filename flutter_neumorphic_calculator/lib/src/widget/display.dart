import 'package:flutter/widgets.dart';

class CalculatorDisplay extends StatelessWidget {
  final String input;
  final String output;
  final TextStyle? inputStyle;
  final TextStyle? outputStyle;

  const CalculatorDisplay({
    super.key,
    required this.input,
    required this.output,
    this.inputStyle,
    this.outputStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(input, style: inputStyle),
        Text(
          output,
          style: outputStyle ??
              const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}