import 'package:flutter_calculator_1/features/calculator/calculator_entities.dart';
import 'package:flutter_calculator_1/features/calculator/data/repositories/calculator_repository_implementation.dart';
import 'package:flutter_calculator_1/features/calculator/domain/use_cases/calculator_use_case.dart';
import 'package:flutter_riverpod/legacy.dart';

// CalculatorEntities state = CalculatorEntities();
// CalculatorEntities get entity => state;

final calculatorProvider =
    StateNotifierProvider<CalculatorNotifier, CalculatorEntities>((
      referenceValue,
    ) {
      return CalculatorNotifier();
    });

class CalculatorNotifier extends StateNotifier<CalculatorEntities> {
  final CalculatorUseCase _calculatorUseCase;

  CalculatorNotifier()
    : _calculatorUseCase = CalculatorUseCase(
        CalculatorRepositoryImplementation(),
      ),
      super(const CalculatorEntities());

  // When user press any numeric number
  void pressNumber(String number) {
    if (state.shouldResetDisplay || state.display == "0") {
      state = state.copyWith(display: number, shouldResetDisplay: false);
    } else {
      state = state.copyWith(display: state.display + number);
    }
  }

  // When user press an operation
  void pressOperation(String operation) {
    final double currentValue = double.parse(state.display);
    if (state.operation != null && !state.shouldResetDisplay) {
      final result = _calculatorUseCase.performCalculation(
        state.firstOperand!,
        currentValue,
        state.operation!,
      );

      state = CalculatorEntities(
        display: _formatResult(result),
        operation: operation,
        firstOperand: result,
        shouldResetDisplay: true,
      );
    } else {
      state = state.copyWith(
        operation: operation,
        firstOperand: currentValue,
        shouldResetDisplay: true,
      );
    }
  }

  // When user clear the whole calculation
  void clear() {
    state = const CalculatorEntities();
  }

  // When user calculates a value
  void calculate() {
    if (state.operation == null || state.firstOperand == null) {
      return;
    }
    try {
      final double currentValue = double.parse(state.display);
      final result = _calculatorUseCase.performCalculation(
        state.firstOperand!,
        currentValue,
        state.operation!,
      );
      state = CalculatorEntities(
        display: _formatResult(result),
        shouldResetDisplay: true,
      );
    } catch (e) {
      state = const CalculatorEntities(display: "Error");
    }
  }

  // When user wants to calculate percentage
  void calculatePercentage() {
    final double currentValue = double.parse(state.display);

    try {
      final result = _calculatorUseCase.calculatePercentage(currentValue);
      state = state.copyWith(
        display: _formatResult(result),
        shouldResetDisplay: true,
      );
    } catch (e) {
      state = const CalculatorEntities(display: "Error");
    }
  }

  // When user wants to change sign from "+" to "-" or vice versa.
  void toggleSign() {
    final double currentValue = double.parse(state.display);
    try {
      final result = _calculatorUseCase.toggleNumberSign(currentValue);
      state = state.copyWith(
        display: _formatResult(result),
        shouldResetDisplay: false,
      );
    } catch (e) {
      state = const CalculatorEntities(display: "Error");
    }
  }

  // When user press decimal
  void pressDecimal() {
    if (state.shouldResetDisplay) {
      state = state.copyWith(display: "0.", shouldResetDisplay: false);
    } else if (!state.display.contains(".")) {
      state = state.copyWith(display: "${state.display}.");
    }
  }

  // When user wants result it format the result accordingly
  String _formatResult(double result) {
    if (result % 1 == 0) {
      return result.toInt().toString();
    } else {
      return result
          .toStringAsFixed(5)
          .replaceAll(RegExp(r"0*$"), "")
          .replaceAll(RegExp(r"\.$"), "");
    }
  }
}
