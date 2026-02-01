import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/card_item_provider.dart';

class CartScreen extends StatelessWidget {
  static const routeName = '/cart';

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Panier')),
      body: Column(
        children: [
          Text('Total: ${cart.totalAmount} €'),
          ElevatedButton(
            onPressed: () {
              cart.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Commande confirmée')),
              );
            },
            child: Text('Commander'),
          ),
        ],
      ),
    );
  }
}
