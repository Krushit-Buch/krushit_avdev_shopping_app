import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:krushit_avdev_shopping_app/CustomWidgets/items.dart';

class ApiService {
  static const base = 'https://dummyjson.com/products';         //BASE API URL

  //KB: fetch one page; limit & skip for pagination
  Future<List<Items>> fetchProducts({int limit = 20, int skip = 0}) async {
    final url = Uri.parse('$base?limit=$limit&skip=$skip');
    final resp = await http.get(url);
    if (resp.statusCode != 200) {
      throw Exception('Failed to load products: ${resp.statusCode}');
    }
    final Map<String, dynamic> data = jsonDecode(resp.body);
    final products = (data['products'] as List)
        .map((p) => Items.fromJson(p as Map<String, dynamic>))
        .toList();
    return products;
  }

  Future<Items> fetchProductById(int id) async {
    final url = Uri.parse('$base/$id');
    final resp = await http.get(url);
    if (resp.statusCode != 200) throw Exception('Product not found');
    return Items.fromJson(jsonDecode(resp.body));
  }
}
