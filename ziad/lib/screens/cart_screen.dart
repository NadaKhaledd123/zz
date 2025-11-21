import 'package:e_commerce_sewedy/providers/auth_provider.dart';
import 'package:e_commerce_sewedy/providers/cart_provider.dart';
import 'package:e_commerce_sewedy/widgets/cart_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var userId = context.read<AuthProvider>().user!.customerId;
    return Scaffold(
      appBar: AppBar(title: const Text('Cart Screen')),
      body: Column(
        children: [
          Expanded(
            child: Consumer<CartProvider>(
              builder: (context, myProvider, child) {
                final cardList = myProvider.cartModel?.cartItems;
                if (cardList == null) {
                  myProvider.getCartById(userId: userId);
                  return Center(child: CircularProgressIndicator());
                } else if (cardList.isEmpty) {
                  return Center(child: Text("Your Cart Is Empty"));
                } else {
                  return ListView.builder(
                    itemCount: cardList.length,
                    itemBuilder: (context, index) {
                      return CartItem(item: cardList[index], userId: userId);
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
