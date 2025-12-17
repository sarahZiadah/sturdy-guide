import "package:dio/dio.dart";
import 'package:product/model/product_model.dart';

class ProductService {
  final Dio _dio = Dio();
  final String baseUrl = "http://10.0.2.2:8000/api";
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _dio.get("$baseUrl/getProducts");
      if (response.statusCode == 200) {
        final data = response.data;
        List items = [];
        if (data is Map && data.containsKey('data')) {
          items = data['data'];
        } else if (data is List) {
          items = data;
        }
        return items.map((e) {
          if (e is Map<String, dynamic>) return ProductModel.fromJson(e);
          return ProductModel.fromJson({});
        }).toList();
      }
    } catch (e) {
      print("Error fetching products: $e");
    }
    return [];
  }
}