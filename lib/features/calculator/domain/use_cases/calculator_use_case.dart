import 'package:flutter_calculator_1/features/calculator/domain/repositories/calculator_repository.dart';

class CalculatorUseCase {
  final CalculatorRepository repository;
  CalculatorUseCase(this.repository);

  double performCalculation(
    double firstOperand,
    double secondOperand,
    String operation,
  ) {
    return repository.calculate(firstOperand, secondOperand, operation);
  }

  double calculatePercentage(double value) {
    return repository.percentage(value);
  }

  double toggleNumberSign(double value) {
    return repository.toggleSign(value);
  }
}
