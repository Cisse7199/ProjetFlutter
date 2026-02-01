import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import './providers/card_item_provider.dart';
import './providers/product_provider.dart';

import './screens/categories_screens.dart';
import './screens/product_screen.dart';
import './screens/product_detail_screen.dart';
import './screens/card_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          elevation: 10,
          centerTitle: true,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color.fromARGB(255, 6, 10, 241),
        ),
      ),
      home: const HomePage(),
      routes: {
        ProductsScreen.routeName: (_) =>  ProductsScreen(),
        ProductDetailScreen.routeName: (_) => ProductDetailScreen(),
        CartScreen.routeName: (_) =>  CartScreen(),
      },
    );
  }
}

/// --- Page d'accueil stylisée ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Exemple : Liste de catégories
    final categories = [
      {'title': 'Vêtements', 'color': const Color.fromRGBO(116, 149, 157, 1)},
      {'title': 'Électronique', 'color': const Color.fromARGB(255, 116, 133, 147)},
      {'title': 'Maison', 'color': const Color.fromARGB(255, 119, 148, 121)},
      {'title': 'Livres', 'color': const Color.fromARGB(255, 162, 147, 125)},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Commerce'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushNamed(context, CartScreen.routeName);
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.indigo,
              ),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart),
              title: const Text('Panier'),
              onTap: () {
                Navigator.pushNamed(context, CartScreen.routeName);
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 colonnes
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 3 / 2,
          ),
          itemBuilder: (ctx, i) {
            final cat = categories[i];
            return GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, ProductsScreen.routeName);
              },
              child: Container(
                decoration: BoxDecoration(
                  color: cat['color'] as Color,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    cat['title'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
