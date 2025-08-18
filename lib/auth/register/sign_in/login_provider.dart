import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:online_api_shoping_app/bottom%20nav/bottom_navigation.dart';

import 'package:online_api_shoping_app/services/api_services.dart';
import 'package:online_api_shoping_app/shared_preferences/prefs.dart';

class LoginProvider extends ChangeNotifier {
  Future<void> login(context, String email, String password) async {
    //define the Url

    final url = ApiServices.loginUrl;

    var response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    // print(response.statusCode);
    var data = jsonDecode(response.body);
    await Prefs.saveAccess_Token(data['access_token']);

    print(data['access_token']);

    if (response.statusCode == 201) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => BottomNavigation()),
      );
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Processing Registration')));

      // print('success');
    } else {
      print(' something went wrong');
    }
    notifyListeners();
  }
}
