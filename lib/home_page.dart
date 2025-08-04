import 'package:flutter/material.dart';
import 'package:online_api_shoping_app/provide/product_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void fetchData() async {
    Provider.of<ProductProvider>(context, listen: false).getProducts();
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  // Track selected button
  String _selectedButton = 'All';

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().productList;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 226, 226),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 247, 226, 226),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('images/bxs_category.png', height: 45),
            const Text('Hello Zakie\nJakarta, IND'),
            Image.asset('images/bussiness-man.png', height: 45),
          ],
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.search,
                            color: Colors.black,
                          ),
                          filled: true,
                          prefixIconColor: Colors.white,
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 45),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Image.asset('images/Vector (1).png'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              Container(
                width: 390,
                height: 160,
                padding: const EdgeInsets.symmetric(horizontal: 23),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 140),
                      child: const Text(
                        'Big Sale',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 200),
                      child: Text(
                        'Get the trendy\nFashion at a discount\nof up to 50%',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSelectableButton('All'),
                  _buildSelectableButton('Popular'),
                  _buildSelectableButton('Recent'),
                  _buildSelectableButton('Recommended'),
                ],
              ),
              SizedBox(height: 10),
              Expanded(
                child:
                    products == null
                        ? Center(child: CircularProgressIndicator())
                        : GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                mainAxisSpacing: 20,
                                crossAxisCount: 2,
                                crossAxisSpacing: 20,
                                childAspectRatio: 0.6,
                              ),
                          itemBuilder: (context, index) {
                            final product = products[index];
                            return Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                  child:
                                      product.images!.isEmpty
                                          ? Text('No image')
                                          : ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                            child: Hero(
                                              tag: product.id!,
                                              child: Image.network(
                                                product.images![0],
                                                height: 250,
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(product.title!),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '\$${product.price}',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                          Icon(
                                            Icons.favorite,
                                            color: Colors.orange,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
              ),
            ],
          ),
          Positioned(
            height: 200,
            top: 80,
            right: 120,
            child: Image.asset('images/925526-middle 1.png'),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectableButton(String label) {
    bool isSelected = _selectedButton == label;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _selectedButton = label;
        });
      },
      style: ElevatedButton.styleFrom(
        foregroundColor: isSelected ? Colors.white : Colors.black,
        backgroundColor: isSelected ? Colors.orange : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        elevation: isSelected ? 4 : 1,
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
