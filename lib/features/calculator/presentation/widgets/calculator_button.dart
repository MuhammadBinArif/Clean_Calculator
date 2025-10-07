import 'package:flutter/material.dart';

class CalculatorButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isOperation;
  final bool isEquals;
  final bool isZero;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isOperation = false,
    this.isEquals = false,
    this.isZero = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    Color backgroundColor;
    Color textColor;

    if (isEquals) {
      backgroundColor = colorScheme.primary;
      textColor = colorScheme.onPrimary;
    } else if (isOperation) {
      backgroundColor = colorScheme.secondary;
      textColor = colorScheme.onSecondary;
    } else {
      backgroundColor = colorScheme.surface;
      textColor = colorScheme.onSurface;
    }
    return Container(
      margin: const EdgeInsets.all(4),
      child: Material(
        borderRadius: BorderRadius.circular(16),
        color: backgroundColor,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Container(
            width: isZero ? 152 : 72,
            height: 72,
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
