import 'dart:convert';
import 'package:http/http.dart' as http;

import 'product.dart';

class ProductApiClient {
  Future<List<Product>> getProducts() async {
    final uri = Uri.https('dummyjson.com', '/products', {'limit': '0'});

    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Ошибка загрузки продуктов. Код: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final items = data['products'] as List;
    return [
      for (final item in items) Product.fromJson(item as Map<String, dynamic>),
    ];
  }

  Future<List<String>> getCategories() async {
    final uri = Uri.https('dummyjson.com', '/products/category-list');

    final response = await http.get(uri).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Ошибка загрузки категорий. Код: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as List;
    return [for (final item in data) item.toString()];
  }
}
