import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/app_env.dart';
import '../models/product.dart';

class ProductService {
  Future<List<Product>> fetchProducts(AppEnvironment env) async {
    final String apiUrl = '${env.baseUrl}products.json';
    try {
      final response = await http.get(Uri.parse(apiUrl)).timeout(
        const Duration(seconds: 5),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }
}
