import 'package:flutter/material.dart';
import '../models/product.dart';
import '../screens/product_detail_screen.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  ProductItem(this.product);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          ProductDetailScreen.routeName,
          arguments: product,
        );
      },
      child: Card(
        child: Column(
          children: [
            Hero(
              tag: product.id,
              child: Image.network(product.imageUrl, height: 100),
            ),
            Text(product.title),
            Text('${product.price} €'),
          ],
        ),
      ),
    );
  }
}
