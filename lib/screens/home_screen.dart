import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';
import 'cart_screen.dart';
import 'product_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = const ['Apples', 'Bananas', 'Cookies', 'Milk', 'Bread'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop — Provider (3 layers)'),
        actions: [
          // Only this badge needs to react to changes ⇒ watch()
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.shopping_cart, size: 28),
                  Positioned(
                    right: 0,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.red,
                      child: Text(
                        context.watch<CartModel>().count.toString(), // 👈 watch
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // ⬇️ No callbacks passed. ProductList can access CartModel via context.
      body: ProductList(products: products),
    );
  }
}