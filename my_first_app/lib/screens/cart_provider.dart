import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  List<Product> items = [];

  void add(Product p) {
    items.add(p);
    notifyListeners();
  }

  void remove(Product p) {
    items.remove(p);
    notifyListeners();
  }
}
