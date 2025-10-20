import 'package:flutter/foundation.dart';

class CartModel extends ChangeNotifier {
  final Map<String, double> _productPrices = {
    'Apples': 1.50,
    'Bananas': 0.99,
    'Cookies': 3.25,
    'Milk': 2.25,
    'Bread': 2.00,
  };

  final List<String> _items = [];
  List<String> get items => List.unmodifiable(_items);
  int get count => _items.length;
  
  double get totalPrice => _items.fold(
    0.0,
    (sum, item) => sum + (_productPrices[item] ?? 0),
  );

  double? getPrice(String product) => _productPrices[product];

  void add(String item) {
    _items.add(item);
    notifyListeners(); // 🔔 rebuilds listeners
  }

  void remove(String item) {
    _items.remove(item);
    notifyListeners();
  }
}