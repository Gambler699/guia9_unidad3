// lib/main.dart - CORREGIDO

import 'package:flutter/material.dart';
import 'calculator.dart';

void main() {
  // ✅ CORRECCIÓN: Eliminar la palabra clave 'const'
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // NOTA: Asegúrate de que aquí TAMBIÉN se haya eliminado 'const'
  MyApp({super.key});

  final Calculator calc = Calculator();

  @override
  Widget build(BuildContext context) {
    int result = calc.add(2, 3);

    return MaterialApp(
      title: 'Demo Pruebas Unitarias',
      home: Scaffold(
        appBar: AppBar(title: const Text('Demo Pruebas Unitarias')),
        body: Center(child: Text('El resultado de (2 + 3) es = $result')),
      ),
    );
  }
}
