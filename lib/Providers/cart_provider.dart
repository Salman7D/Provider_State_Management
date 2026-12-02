import 'package:assignment_12/Core/cart_item.dart';
import 'package:assignment_12/Core/product.dart';
import 'package:flutter/cupertino.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);


  int get totalItems {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }


  double get subtotal {
    return _items.fold(
      0,
          (sum, item) => sum + item.totalPrice,
    );
  }


  double get discount {
    return subtotal > 2000 ? subtotal * 0.10 : 0;
  }


  double get finalTotal {
    return subtotal - discount;
  }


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


  void increaseQuantity(int productId) {
    final index = _items.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index >= 0) {
      _items[index].quantity++;
      notifyListeners();
    }
  }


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


  void removeFromCart(int productId) {
    _items.removeWhere(
          (item) => item.product.id == productId,
    );

    notifyListeners();
  }


  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
