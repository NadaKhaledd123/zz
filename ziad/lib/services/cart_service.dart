import 'package:dio/dio.dart';
import 'package:e_commerce_sewedy/models/cart_item_model.dart';

class CartService {
  static Dio _dio = Dio();
  static Future<CartModel> getCartById({required int userId}) async {
    try {
      Response response = await _dio.get(
        "https://ecommerceflutter2.runasp.net/api/Cart/$userId",
      );
      return CartModel.fromJson(json: response.data);
    } on DioException catch (e) {
      throw Exception('Failed to fetch cart: ${e.message}');
    } catch (otherError) {
      throw Exception(otherError.toString());
    }
  }

  static Future<String> addToCart({
    required int productId,
    required int userId,
  }) async {
    try {
      Response response = await _dio.post(
        "https://ecommerceflutter2.runasp.net/api/Cart/$userId/add-product",
        data: {"productId": productId},
      );
      return response.data['message'];
    } on DioException catch (e) {
      throw Exception('Failed to add to cart: ${e.message}');
    } catch (otherError) {
      throw Exception(otherError.toString());
    }
  }

  static Future<String> removeProductFromCart({
    required int productId,
    required int userId,
  }) async {
    try {
      Response response = await _dio.delete(
        "https://ecommerceflutter2.runasp.net/api/Cart/$userId/remove-product",
        data: {"productId": productId},
      );
      return response.data['message'];
    } on DioException catch (e) {
      throw Exception('Failed to add to cart: ${e.message}');
    } catch (otherError) {
      throw Exception(otherError.toString());
    }
  }
}
