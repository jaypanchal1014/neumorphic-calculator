import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_calculator/flutter_neumorphic_calculator.dart';

class NeumorphicButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final NeumorphicCalculatorTheme theme;
  final Color? textColor;

  const NeumorphicButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.theme,
    this.onLongPress,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      // 🔥 full grid cell occupy
      child: GestureDetector(
        behavior: HitTestBehavior.opaque, // 🔥 ensure tap works everywhere
        onTap: onTap,
        onLongPress: onLongPress,
        child: Container(
          margin: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: theme.backgroundColor,
            borderRadius: BorderRadius.circular(theme.borderRadius),
            boxShadow: [
              // 🌟 light shadow (top-left)
              BoxShadow(
                color: theme.lightShadow,
                offset: Offset(-theme.depth, -theme.depth),
                blurRadius: theme.depth,
              ),
              // 🌑 dark shadow (bottom-right)
              BoxShadow(
                color: theme.darkShadow,
                offset: Offset(theme.depth, theme.depth),
                blurRadius: theme.depth,
              ),
            ],
          ),
          child: Center(
            child: Text(
              text,
              style: theme.buttonTextStyle.copyWith(
                color: textColor ?? theme.buttonTextStyle.color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
