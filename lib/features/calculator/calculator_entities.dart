// Here we are creating a widget named CalculatorEntities
// We can use it again and again without creating it again and again from scratch
class CalculatorEntities {
  final String display;
  final String? operation;
  final double? firstOperand;
  final bool shouldResetDisplay;

  // If user do not provide value for display and shouldResetDisplay it passes the default values which we have given
  const CalculatorEntities({
    this.display = "0",
    this.operation,
    this.firstOperand,
    this.shouldResetDisplay = false,
  });

  // To change the state without changing the previous one
  CalculatorEntities copyWith({
    String? display,
    String? operation,
    double? firstOperand,
    bool? shouldResetDisplay,
  }) {
    return CalculatorEntities(
      display: display ?? this.display, // If provided ?? else use the current
      operation:
          operation ?? this.operation, // If provided ?? else use the current
      firstOperand:
          firstOperand ??
          this.firstOperand, // If provided ?? else use the current
      shouldResetDisplay:
          shouldResetDisplay ??
          this.shouldResetDisplay, // If provided ?? else use the current
    );
  }
}
