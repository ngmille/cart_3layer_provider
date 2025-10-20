import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_model.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(title: Text('$name Details')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(name, style: const TextStyle(fontSize: 30, color: Colors.black)),
              const SizedBox(height: 16),
              Text(
                'Price: \$${cart.getPrice(name)?.toStringAsFixed(2) ?? '0.00'}',
                style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black)
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () => context.read<CartModel>().add(name),
                child: const Text('Add to Cart'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}