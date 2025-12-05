// test/cart_test.dart

import 'package:guia9_unidad3/cart.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Cart cart;

  setUp(() {
    cart = Cart();
  });

  group('Cart Unit Tests', () {
    test('El carrito debe empezar vacío (conteo 0)', () {
      expect(cart.getItemCount(), 0);
    });

    test('addProduct debe añadir el producto e incrementar el conteo', () {
      cart.addProduct('Laptop');
      expect(cart.getItemCount(), 1);

      cart.addProduct('Laptop'); // Añadir el mismo producto
      expect(cart.getItemCount(), 2);
    });

    test('removeProduct debe decrementar el conteo', () {
      cart.addProduct('Mouse');
      cart.addProduct('Mouse');

      cart.removeProduct('Mouse');
      expect(cart.getItemCount(), 1);
    });

    test(
      'removeProduct debe eliminar el producto si la cantidad llega a 0',
      () {
        cart.addProduct('Teclado');

        cart.removeProduct('Teclado');
        expect(cart.getItemCount(), 0);
      },
    );
  });
}
