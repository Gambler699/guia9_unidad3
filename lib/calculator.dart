// lib/calculator.dart

class Calculator {
  // Suma
  int add(int a, int b) => a + b;

  // Resta
  int subtract(int a, int b) => a - b;

  // Multiplicación
  int multiply(int a, int b) => a * b;

  // División con manejo de error (lanza ArgumentError si b es 0)
  double divide(int a, int b) {
    if (b == 0) {
      throw ArgumentError("Division by zero");
    }
    return a / b;
  }
}
