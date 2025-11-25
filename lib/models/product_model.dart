class Product {
  String name;
  double price;
  String category;
  String? imageUrl;
  String description;

  Product({
    required this.name,
    required this.price,
    this.imageUrl,
    required this.category,
    this.description = '',
  });
}
