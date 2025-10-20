import 'package:flutter/material.dart';
import 'product_tile.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key, required this.products});
  final List<String> products;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: products.map((p) => ProductTile(name: p)).toList(),
    );
  }
}