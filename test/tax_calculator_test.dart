// test/tax_calculator_test.dart

import 'package:guia9_unidad3/tax_calculator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late TaxCalculator calculator;
  const double delta = 0.00001;

  setUp(() {
    calculator = TaxCalculator();
  });

  group('TaxCalculator Unit Tests (IGV 18%)', () {
    test(
      'Calcula el IGV correctamente para la lista de ejemplo [100, 250, 50]',
      () {
        // 18.0 + 45.0 + 9.0 = 72.0
        final List<double> prices = [100.0, 250.0, 50.0];
        final result = calculator.calculateIGV(prices);
        expect(result, closeTo(72.0, delta));
      },
    );

    test('Retorna 0.0 si la lista de precios está vacía', () {
      final List<double> prices = [];
      final result = calculator.calculateIGV(prices);
      expect(result, 0.0);
    });
  });
}
