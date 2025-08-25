import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: "https://fakestoreapi.com"));

  Future<List<dynamic>> getProducts() async {
    final response = await _dio.get("/products?limit=5");
    return response.data;
  }
}
