import 'dart:io';

import 'package:flutter_restapi/model/product.dart';
import 'package:get/get.dart';

class ProductController extends GetxController{
  var isLoading = false.obs;
  final String url = "https://dummyjson.com";
  List<Product> products = <Product>[].obs;

  @override
  void onInit() async {
    super.onInit();
    getProducts();
  }

  getProducts() async {
    isLoading(true);
    final response = await GetConnect().get("$url/products/category/smartphones");
    isLoading(false);
    if (response.status.code == HttpStatus.ok) {
      final Map<String, dynamic> data = response.body;
      products = List<Product>.from(data["products"].map((e) => Product.fromMap(e))).toList(); 
    }
  }
}