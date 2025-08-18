import 'package:flutter/material.dart';
import 'package:online_api_shoping_app/auth/register/create_users.dart';
import 'package:online_api_shoping_app/provide/product_provider.dart';
import 'package:online_api_shoping_app/shared_preferences/prefs.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Prefs.init();
  await Prefs.initCheck();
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
        home: UserForm(),
      ),
    );
  }
}
