class ProductModel {
  final int id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
  });
}

class Product {
  final List<ProductModel> products;
  Product({required this.products});

  factory Product.fromJson({required List json}) {
    List<ProductModel> productList = json
        .map(
          (item) => ProductModel(
            id: item['id'],
            name: item['name'],
            description: item['description'],
            price: item['price'],
            imageUrl: item['imagePath'],
          ),
        )
        .toList();
    return Product(products: productList);
  }
}
