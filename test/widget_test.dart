// test/widget_test.dart

import 'package:flutter_test/flutter_test.dart';

import 'package:guia9_unidad3/main.dart'; // Importa tu main

void main() {
  // Renombramos la prueba para reflejar lo que realmente verifica tu app.
  testWidgets(
    'Verifica que el resultado de la calculadora (2+3=5) se muestre correctamente',
    (WidgetTester tester) async {
      // 1. Build our app (ya corregimos el 'const' en pasos anteriores)
      await tester.pumpWidget(MyApp());

      // 2. Definimos el texto que DEBERÍA mostrarse en base a tu main.dart
      final String expectedText = 'El resultado de (2 + 3) es = 5';

      // 3. Verificamos que el texto esperado SÍ se encuentre.
      expect(find.text(expectedText), findsOneWidget);

      // Verificamos que el texto '0' y '1' del contador ya NO exista (para confirmación)
      expect(find.text('0'), findsNothing);
      expect(find.text('1'), findsNothing);

      // NOTA: El resto del código que intenta hacer tap en el ícono '+'
      // debe eliminarse, ya que no tienes un ícono '+' en tu app simple.
      // Si tienes líneas como:
      // await tester.tap(find.byIcon(Icons.add));
      // elimínalas o coméntalas.
    },
  );
}
