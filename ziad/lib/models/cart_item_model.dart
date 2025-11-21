class CartItemModel {
  final int id;
  final String name;
  final double price;
  final String images;
  CartItemModel({
    required this.id,
    required this.name,
    required this.price,
    required this.images,
  });
}

class CartModel {
  final List<CartItemModel> cartItems;
  double total_price;
  CartModel({required this.cartItems, this.total_price = 0});

  factory CartModel.fromJson({required Map<String, dynamic> json}) {
    List<CartItemModel> cartItemList = json['products'].map<CartItemModel>((
      item,
    ) {
      return CartItemModel(
        id: item['id'],
        name: item['name'],
        price: item['price'],
        images: item['imagePath'],
      );
    }).toList();
    return CartModel(cartItems: cartItemList, total_price: json['totalPrice']);
  }
}
