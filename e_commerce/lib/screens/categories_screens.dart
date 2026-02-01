import 'package:flutter/material.dart';
import './product_screen.dart';

class CategoriesScreen extends StatelessWidget {
  final categories = ['Mode', 'Tech'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Catégories')),
      body: GridView.builder(
        itemCount: categories.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (ctx, i) => GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              ProductsScreen.routeName,
              arguments: categories[i],
            );
          },
          child: Card(
            child: Center(child: Text(categories[i])),
          ),
        ),
      ),
    );
  }
}
