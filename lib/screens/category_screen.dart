import 'package:flutter/material.dart';
import 'package:online_api_shoping_app/provide/product_provider.dart';
import 'package:provider/provider.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Category')),
      body: Consumer<ProductProvider>(
        builder: (context, categories, child) {
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemCount: categories.categories!.length,
            itemBuilder: (context, index) {
              final newCategory = categories.categories![index];
              return categories.categories == null
                  ? Center(child: CircularProgressIndicator())
                  : Column(
                    children: [
                      Image.network(newCategory.image.toString()),
                      Text(newCategory.name.toString()),
                    ],
                  );
            },
          );
        },
      ),
    );
  }
}
