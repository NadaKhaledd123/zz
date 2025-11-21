import 'package:e_commerce_sewedy/models/product_model.dart';
import 'package:e_commerce_sewedy/providers/auth_provider.dart';
import 'package:e_commerce_sewedy/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class ProductItem extends StatelessWidget {
  ProductModel item;
  ProductItem({required this.item, super.key});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            item.imageUrl,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.image, color: Colors.blue, size: 60),
          ),
          Text(item.name),
          Text('\$${item.price.toString()}'),
          SizedBox(height: 10),
          Consumer<CartProvider>(
            builder: (context, myProvider, child) {
              final cartList = myProvider.cartModel?.cartItems;
              bool isInCart =
                  cartList?.any((element) => element.id == item.id) ?? false;
              return ElevatedButton(
                onPressed: () {
                  var userId = context.read<AuthProvider>().user!.customerId;
                  if (isInCart) {
                    myProvider.removeProductFromCart(
                      userId: userId,
                      productId: item.id,
                    );
                  } else {
                    myProvider.addProductToCart(
                      userId: userId,
                      productId: item.id,
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: isInCart ? Colors.redAccent : Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: Text(isInCart ? "Added to Cart" : "Add to cart"),
              );
            },
          ),
        ],
      ),
    );
  }
}
