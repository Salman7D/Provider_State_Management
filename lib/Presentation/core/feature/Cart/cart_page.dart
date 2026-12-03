import 'package:assignment_12/Presentation/core/widgets/cart_item_card.dart';
import 'package:assignment_12/Providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Shopping Cart'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Consumer<CartProvider>(
        builder: (context, cart, child) {
          // Empty Cart
          if (cart.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.shopping_cart_outlined,
                    size: 90,
                    color: Colors.grey,
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Your Cart is Empty!',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text('Add some products to your cart.'),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Continue Shopping'),
                  ),
                ],
              ),
            );
          }

          // Cart with Products
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: cart.items.length,
                  itemBuilder: (context, index) {
                    final item = cart.items[index];

                    return CartItemCard(
                      item: item,

                      onIncrease: () {
                        context
                            .read<CartProvider>()
                            .increaseQuantity(item.product.id);
                      },

                      onDecrease: () {
                        context
                            .read<CartProvider>()
                            .decreaseQuantity(item.product.id);
                      },

                      onRemove: () {
                        context
                            .read<CartProvider>()
                            .removeFromCart(item.product.id);
                      },
                    );
                  },
                ),
              ),

              // Cart Summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.15),
                      blurRadius: 8,
                      offset: const Offset(0, -3),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Cart Summary',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    _summaryRow(
                      'Total Items',
                      '${cart.totalItems}',
                    ),

                    _summaryRow(
                      'Subtotal',
                      '৳${cart.subtotal.toStringAsFixed(2)}',
                    ),

                    _summaryRow(
                      'Discount (10%)',
                      '- ৳${cart.discount.toStringAsFixed(2)}',
                      color: Colors.green,
                    ),

                    const Divider(height: 25),

                    _summaryRow(
                      'Final Total',
                      '৳${cart.finalTotal.toStringAsFixed(2)}',
                      isBold: true,
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<CartProvider>().clearCart();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.all(14),
                        ),
                        child: const Text('Clear Cart'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _summaryRow(
      String title,
      String value, {
        Color? color,
        bool isBold = false,
      }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),

          Text(
            value,
            style: TextStyle(
              fontSize: isBold ? 18 : 15,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
