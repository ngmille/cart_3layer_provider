import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Whole screen should update when the cart changes ⇒ watch()
    final cart = context.watch<CartModel>(); // 👈 watch

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) {
                final item = cart.items[index];
                return ListTile(
                  title: Text(item),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    // Action only ⇒ read()
                    onPressed: () =>
                        context.read<CartModel>().remove(item), // 👈 read
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Total: \$${cart.totalPrice.toStringAsFixed(2)}',
            ),
          ),
        ]
      )
    );
  }
}
