// lib/cart.dart

class Cart {
  // Mapa para almacenar productos (String) y su cantidad (int)
  final Map<String, int> _items = {};

  // Añade un producto al carrito o incrementa la cantidad si ya existe.
  void addProduct(String product) {
    if (_items.containsKey(product)) {
      _items[product] = _items[product]! + 1;
    } else {
      _items[product] = 1;
    }
  }

  // Elimina una unidad del producto. Si la cantidad llega a 0, elimina la clave.
  void removeProduct(String product) {
    if (_items.containsKey(product)) {
      if (_items[product]! > 1) {
        _items[product] = _items[product]! - 1;
      } else {
        _items.remove(product);
      }
    }
  }

  // Retorna la cantidad total de unidades en el carrito
  int getItemCount() {
    int count = 0;
    // Sumamos las cantidades (values) de todos los productos
    _items.values.forEach((quantity) {
      count += quantity;
    });
    return count;
  }
}
