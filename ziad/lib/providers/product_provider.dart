import 'package:e_commerce_sewedy/models/product_model.dart';
import 'package:e_commerce_sewedy/services/product_service.dart';
import 'package:flutter/material.dart';

class ProductProvider extends ChangeNotifier {
  Product? products;
  Future<void> fetchAllProducts() async {
    products = await ProductService.getAllProducts();
    notifyListeners();
  }
}
