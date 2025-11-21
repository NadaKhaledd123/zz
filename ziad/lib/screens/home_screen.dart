import 'package:e_commerce_sewedy/providers/product_provider.dart';
import 'package:e_commerce_sewedy/screens/cart_screen.dart';
import 'package:e_commerce_sewedy/widgets/cutsom_product_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        actions: [
          IconButton(
            icon: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.shopping_cart, color: Colors.black, size: 40),
            ),
            onPressed: () {
              // Navigate to cart screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, myProvider, child) {
          var myProducts = myProvider.products?.products;
          if (myProvider.products == null) {
            myProvider.fetchAllProducts();
            return const Center(child: CircularProgressIndicator());
          }

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: myProducts?.length ?? 0,
            itemBuilder: (context, index) {
              return ProductItem(item: myProducts![index]);
            },
          );
        },
      ),
    );
  }
}
