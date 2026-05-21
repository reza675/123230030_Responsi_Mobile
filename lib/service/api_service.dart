import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  // Fetch daftar products

  static Future<List<dynamic>> getProducts({int page = 0}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products?page=$page'),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Gagal fetch products');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // Fetch detail product berdasarkan ID
  static Future<dynamic> getProductDetail(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/$id'),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Gagal fetch detail product');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
