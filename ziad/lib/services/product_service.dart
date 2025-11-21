import 'package:dio/dio.dart';
import 'package:e_commerce_sewedy/models/product_model.dart';

class ProductService {
  static Dio _dio = Dio();
  static Future<Product> getAllProducts() async {
    try {
      Response response = await _dio.get(
        "https://ecommerceflutter2.runasp.net/api/Product/all",
      );
      return Product.fromJson(json: response.data);
    } on DioException catch (e) {
      throw Exception('Failed to fetch products: ${e.message}');
    } catch (otherError) {
      throw Exception(otherError.toString());
    }
  }
}
