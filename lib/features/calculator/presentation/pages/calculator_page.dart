import 'package:flutter/material.dart';
// import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_calculator_1/core/constants/app_constants.dart';
import 'package:flutter_calculator_1/features/calculator/presentation/providers/calculator_provider.dart';
import 'package:flutter_calculator_1/features/calculator/presentation/widgets/calculator_button.dart';
import 'package:flutter_calculator_1/features/calculator/presentation/widgets/calculator_display.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CalculatorPage extends ConsumerWidget {
  const CalculatorPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var size = MediaQuery.of(context).size;
    // var width = size.width;
    var height = size.height;
    final calculatorState = ref.watch(calculatorProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsetsGeometry.all(16),
        child: Column(
          children: [
            CalculatorDisplay(value: calculatorState.display),
            SizedBox(height: height * 0.07),
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                childAspectRatio: 1,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: _buildButtons(context, ref),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildButtons(BuildContext context, WidgetRef ref) {
    final List<Widget> buttons = [];
    for (int i = 0; i < AppConstants.buttonLayout.length; i++) {
      for (int j = 0; j < AppConstants.buttonLayout[i].length; j++) {
        String buttonText = AppConstants.buttonLayout[i][j];

        if (buttonText.isEmpty) continue;

        final isOperation = _isOperation(buttonText);
        final isEquals = buttonText == "=";
        final isZero = buttonText == "0";

        buttons.add(
          CalculatorButton(
            text: buttonText,
            isOperation: isOperation,
            isEquals: isEquals,
            isZero: isZero,
            onPressed: () => _onButtonPressed(ref, buttonText),
          ),
        );
      }
    }
    return buttons;
  }

  bool _isOperation(String text) {
    return ["+", "-", "*", "/", "="].contains(text);
  }

  void _onButtonPressed(WidgetRef ref, String buttonText) {
    final notifier = ref.read(calculatorProvider.notifier);

    switch (buttonText) {
      case "C":
        notifier.clear();
        break;
      case "±":
        notifier.toggleSign();
        break;
      case "%":
        notifier.calculatePercentage();
        break;
      case "=":
        notifier.calculate();
        break;
      case ".":
        notifier.pressDecimal();
        break;
      case "+":
      case "-":
      case "*":
      case "/":
        notifier.pressOperation(buttonText);
      default:
        if (RegExp(r"[0-9]").hasMatch(buttonText)) {
          notifier.pressNumber(buttonText);
        }
    }
  }
}
