import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:online_api_shoping_app/model/product_model.dart';
import 'package:online_api_shoping_app/services/api_services.dart';

class ProductProvider extends ChangeNotifier {
  // setter
  List<ProductModel>? _productList;
  // getter
  List<ProductModel>? get productList => _productList;

  Future<void> getProducts() async {
    // defind the url

    final url = ApiServices.productsUrl;
    var response = await http.get(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
    );
    print(response.statusCode);
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      final data = body.map((e) => ProductModel.fromJson(e)).toList();
      _productList = data;
      notifyListeners();
    } else {
      print('Somthing went wrong: ${response.statusCode}');
      throw Exception('Fail to load data');
    }
  }
}
