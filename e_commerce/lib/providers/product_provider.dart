import '../models/product.dart';
import 'package:flutter/material.dart';


class ProductsProvider extends ChangeNotifier {
  final List<Product> _items = [
    Product(
      id: 'p1',
      title: 'Chaussures',
      price: 59.99,
      imageUrl: 'https://picsum.photos/200',
      category: 'Mode',
    ),
    Product(
      id: 'p2',
      title: 'Téléphone',
      price: 799.99,
      imageUrl: 'https://picsum.photos/201',
      category: 'Tech',
    ),
  ];

  List<Product> get items => [..._items];

  List<Product> byCategory(String cat) {
    return _items.where((p) => p.category == cat).toList();
  }
}
