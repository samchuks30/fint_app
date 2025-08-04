import 'package:flutter/material.dart';
import 'package:online_api_shoping_app/bottom%20nav/bottom_navigation.dart';
import 'package:online_api_shoping_app/provide/product_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (contex) => ProductProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        home: BottomNavigation(),
      ),
    );
  }
}
