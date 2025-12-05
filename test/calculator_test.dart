// test/calculator_test.dart

// Importa la clase a probar
import 'package:guia9_unidad3/calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Calculator calc;

  // setUp se ejecuta antes de cada test
  setUp(() {
    calc = Calculator();
  });

  group('Calculator Operations', () {
    test('Suma dos números correctamente', () {
      expect(calc.add(2, 3), 5);
    });

    test('Resta dos números correctamente', () {
      expect(calc.subtract(5, 2), 3);
    });

    test('Multiplica dos números correctamente', () {
      expect(calc.multiply(4, 3), 12);
    });

    test('Divide dos números correctamente', () {
      expect(calc.divide(10, 2), 5.0);
    });

    // CORRECCIÓN: Se usa una función anónima (closure) para verificar la excepción.
    test('Lanza error al dividir por cero', () {
      expect(
        () => calc.divide(5, 0), // <- Aquí está la función que debe fallar
        throwsArgumentError, // <-- Matcher para ArgumentError
      );
    });
  });
}
