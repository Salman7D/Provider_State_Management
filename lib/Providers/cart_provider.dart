import 'package:assignment_12/Core/cart_item.dart';
import 'package:assignment_12/Core/product.dart';
import 'package:flutter/cupertino.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  // Total quantity of all cart items
  int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  // Subtotal calculation
  double get subtotal {
    return _items.fold(
      0,
          (sum, item) => sum + item.totalPrice,
    );
  }

  // 10% discount if subtotal is above 2000
  double get discount {
    return subtotal > 2000 ? subtotal * 0.10 : 0;
  }

  // Final total
  double get finalTotal {
    return subtotal - discount;
  }

  // Add product to cart
  void addToCart(Product product) {
    final index = _items.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(
        CartItem(product: product),
      );
    }

    notifyListeners();
  }

  // Increase quantity
  void increaseQuantity(int productId) {
    final index = _items.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }

  // Decrease quantity
  void decreaseQuantity(int productId) {
    final index = _items.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index >= 0) {
      if (_items[index].quantity > 1) {
        _items[index].quantity--;
      } else {
        _items.removeAt(index);
      }

      notifyListeners();
    }
  }

  // Remove product
  void removeFromCart(int productId) {
    _items.removeWhere(
          (item) => item.product.id == productId,
    );

    notifyListeners();
  }

  // Clear entire cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
