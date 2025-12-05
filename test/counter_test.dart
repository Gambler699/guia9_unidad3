// test/counter_test.dart

// Importa la clase a probar
import 'package:guia9_unidad3/counter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Agrupamos todas las pruebas relacionadas con la clase Counter
  group('Counter', () {
    // Prueba 1: Verifica el valor inicial
    test('value should start at 0', () {
      expect(Counter().value, 0);
    });

    // Prueba 2: Verifica el incremento
    test('value should be incremented', () {
      // Arrange (Preparar)
      final counter = Counter();

      // Act (Ejecutar)
      counter.increment();

      // Assert (Verificar)
      expect(counter.value, 1);
    });

    // Prueba 3: Verifica el decremento
    test('value should be decremented', () {
      // Arrange
      final counter = Counter();

      // Act
      counter.decrement();

      // Assert
      expect(counter.value, -1);
    });
  });
}
