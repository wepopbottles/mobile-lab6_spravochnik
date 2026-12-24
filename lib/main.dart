import 'package:flutter/material.dart';
import 'product_list_screen.dart';

void main() {
  runApp(const ProductApp());
}

class ProductApp extends StatelessWidget {
  const ProductApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Справочник продуктов',
      home: const ProductListScreen(),
    );
  }
}
