import 'package:e_commerce_sewedy/models/cart_item_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

// ignore: must_be_immutable
class CartItem extends StatelessWidget {
  CartItemModel item;
  int userId;
  CartItem({required this.item, required this.userId, super.key});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      elevation: 10,
      child: ListTile(
        leading: Expanded(
          child: Image.network(
            item.images,
            errorBuilder: (context, error, stackTrace) =>
                Icon(Icons.shopping_bag_outlined, color: Colors.teal),
          ),
        ),
        title: Text(item.name, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Price: \$${item.price}"),

        trailing: IconButton(
          icon: Icon(Icons.delete_outline, color: Colors.red),
          onPressed: () {
            context.read<CartProvider>().removeProductFromCart(
              userId: userId,
              productId: item.id,
            );
          },
        ),
      ),
    );
  }
}
