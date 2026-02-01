import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/card_item_provider.dart';

class ProductDetailScreen extends StatelessWidget {
  static const routeName = '/detail';

  @override
  Widget build(BuildContext context) {
    final product = ModalRoute.of(context)!.settings.arguments as Product;
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: Column(
        children: [
          Hero(
            tag: product.id,
            child: Image.network(product.imageUrl),
          ),
          Text('${product.price} €'),
          ElevatedButton(
            onPressed: () {
              cart.addItem(product.id, product.title, product.price);
            },
            child: Text('Ajouter au panier'),
          ),
        ],
      ),
    );
  }
}
