import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product_model.dart';

class ApiService {
  static const String baseUrl =
      'https://dummyjson.com';

  Future<List<Product>> fetchProducts() async {
    final response = await http
        .get(Uri.parse('$baseUrl/products?limit=0'))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List products = data['products'];

      return products
          .map((item) => Product.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }

  Future<Product> fetchProductById(int id) async {
    final response = await http
        .get(Uri.parse('$baseUrl/products/$id'))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode == 200) {
      return Product.fromJson(
        jsonDecode(response.body),
      );
    } else {
      throw Exception('Failed to load product details');
    }
  }
}