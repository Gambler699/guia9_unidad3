// integration_test/app_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:guia9_unidad3/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('Smoke Test de Integración: Verifica texto inicial', (
    WidgetTester tester,
  ) async {
    app.main(); // Llama a la función main para iniciar la app
    await tester.pumpAndSettle(); // Espera a que la UI se estabilice

    // La prueba verifica que el texto de la calculadora esté presente
    expect(find.text('El resultado de (2 + 3) es = 5'), findsOneWidget);
  });
}
