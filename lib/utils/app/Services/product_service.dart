// lib/utils/app/services/product_service.dart

import 'dart:convert';

import 'package:decostar/utils/app/modules/product_page/product_model.dart';
import 'package:http/http.dart' as http;

class ProductService {
  final String? accessToken;

  ProductService({this.accessToken});

  // Base URL for your FastAPI backend.
  // '10.0.2.2' is used for the Android emulator to access the host machine's localhost.
  final String _baseUrl = 'http://10.0.2.2:8000/api/v1/products/';

  // Fetches all products from the backend.
  Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/products'),
      headers: {
        'Content-Type': 'application/json',
        if (accessToken != null) 'Authorization': 'Bearer $accessToken',
      },
    );

    if (response.statusCode == 200) {
      // Decode the JSON response and map it to a list of Product objects.
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => Product.fromJson(json)).toList();
    } else {
      // Throw an exception for any non-200 status code.
      throw Exception('Failed to load products: ${response.statusCode}');
    }
  }

  // Creates a new product on the backend.
  Future<void> createProduct(Product product) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/products'),
      headers: {
        'Content-Type': 'application/json',
        if (accessToken != null) 'Authorization': 'Bearer $accessToken',
      },
      body: jsonEncode(product.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create product: ${response.statusCode}');
    }
  }
}
