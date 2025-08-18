import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:online_api_shoping_app/services/api_services.dart';

class LoginProvider extends ChangeNotifier {
  Future<void> login(String email, String password) async {
    //define the Url

    final url = ApiServices.loginUrl;

    var response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 201) {
      // print('success');
    } else {
      print(' something went wrong');
    }
    notifyListeners();
  }
}
