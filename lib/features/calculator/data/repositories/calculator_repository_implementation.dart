import 'package:flutter_calculator_1/features/calculator/domain/repositories/calculator_repository.dart';

class CalculatorRepositoryImplementation implements CalculatorRepository {
  @override
  double calculate(
    double firstOperand,
    double secondOperand,
    String operation,
  ) {
    switch (operation) {
      case "+":
        return firstOperand + secondOperand;
      case "-":
        return firstOperand - secondOperand;
      case "*":
        return firstOperand * secondOperand;
      case "/":
        if (secondOperand == 0) {
          throw ArgumentError("Cannot divide by zero");
        }
        return firstOperand / secondOperand;
      default:
        throw ArgumentError("Invalid Operation: $operation");
    }
  }

  @override
  double percentage(double value) {
    return value / 100;
  }

  @override
  double toggleSign(double value) {
    return -value;
  }
}
