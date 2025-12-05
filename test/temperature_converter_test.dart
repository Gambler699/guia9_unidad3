// test/temperature_converter_test.dart

import 'package:guia9_unidad3/temperature_converter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late TemperatureConverter converter;
  const double delta = 0.00001; // Tolerancia para la precisión de double

  setUp(() {
    converter = TemperatureConverter();
  });

  group('TemperatureConverter Unit Tests', () {
    // 0°C debe ser 32°F
    test('0°C should convert to 32°F', () {
      final result = converter.celsiumToFahrenheit(0);
      expect(result, closeTo(32.0, delta));
    });

    // 212°F debe ser 100°C
    test('212°F should convert to 100°C', () {
      final result = converter.fahrenheitToCelsium(212);
      expect(result, closeTo(100.0, delta));
    });

    // -40°C debe ser -40°F
    test('-40°C should convert to -40°F', () {
      final result = converter.celsiumToFahrenheit(-40);
      expect(result, closeTo(-40.0, delta));
    });
  });
}
