import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:online_api_shoping_app/services/api_services.dart';

class RegisterProvider extends ChangeNotifier {
  Future<void> register(
    context,
    String name,
    String email,
    String password,
    String avatar,
  ) async {
    //define the Url

    final url = ApiServices.registerUrl;

    var response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'avatar': avatar,
      }),
    );
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 201) {
      // print('success');
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(content: Text('User Created Successfully'));
        },
      );
    } else {
      print(' something went wrong');
    }

    notifyListeners();
  }
}
