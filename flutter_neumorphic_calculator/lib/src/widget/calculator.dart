import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_neumorphic_calculator/flutter_neumorphic_calculator.dart';

enum CalculatorMode { basic, scientific }

class NeumorphicCalculator extends StatelessWidget {
  final CalculatorController controller;
  final NeumorphicCalculatorTheme theme;

  final Function(String)? onResult;
  final List<String>? buttons;
  final bool showDisplay;
  final bool enableHaptic;
  final bool enableLongPressClear;
  final Color? operatorColor;
  final Color? numberColor;
  final CalculatorMode mode;
  final bool autoTheme;

  const NeumorphicCalculator({
    super.key,
    required this.controller,
    this.theme = const NeumorphicCalculatorTheme(),

    this.onResult,
    this.buttons,
    this.showDisplay = true,
    this.enableHaptic = false,
    this.enableLongPressClear = false,
    this.operatorColor,
    this.numberColor,
    this.mode = CalculatorMode.basic,
    this.autoTheme = false,
  });

  @override
  Widget build(BuildContext context) {
    final activeTheme = autoTheme
        ? (Theme.of(context).brightness == Brightness.dark
              ? NeumorphicCalculatorTheme.dark()
              : theme)
        : theme;

    final btns =
        buttons ??
        [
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
        ];

    return Column(
      children: [
        if (showDisplay) ...[
          ValueListenableBuilder(
            valueListenable: controller.input,
            builder: (_, value, __) {
              return Text(value, style: activeTheme.inputTextStyle);
            },
          ),
          ValueListenableBuilder(
            valueListenable: controller.output,
            builder: (_, value, __) {
              return Text(value, style: activeTheme.displayTextStyle);
            },
          ),
        ],

        Flexible(
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: btns.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
            ),
            itemBuilder: (_, i) {
              final val = btns[i];

              final isOperator = ["+", "-", "*", "/", "=", "%"].contains(val);

              return NeumorphicButton(
                text: val,
                theme: activeTheme,
                textColor: isOperator ? operatorColor : numberColor,
                onTap: () {
                  controller.onTap(val);

                  if (enableHaptic) {
                    HapticFeedback.lightImpact();
                  }

                  if (val == "=" && onResult != null) {
                    onResult!(controller.output.value);
                  }
                },
                onLongPress: enableLongPressClear
                    ? () => controller.onTap("C")
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
