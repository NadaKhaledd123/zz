import 'package:dio/dio.dart';
import 'package:e_commerce_sewedy/models/user_model.dart';

class AuthService {
  static Dio _dio = Dio();
  static const String _baseUrl =
      "https://ecommerceflutter2.runasp.net/api/Customer";

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      // login logic
      Response response = await _dio.post(
        "$_baseUrl/login",
        data: {"email": email, "password": password},
      );
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to login: ${e.message}');
    } catch (otherError) {
      throw Exception(otherError.toString());
    }
  }

  static Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
    required String contact,
  }) async {
    try {
      // register logic
      Response response = await _dio.post(
        "$_baseUrl/signup",
        data: {
          "name": name,
          "email": email,
          "password": password,
          "contact": contact,
        },
      );
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception('Failed to register: ${e.message}');
    } catch (otherError) {
      throw Exception(otherError.toString());
    }
  }
}
