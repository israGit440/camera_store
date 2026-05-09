class ProductModel {
  final String id;
  final String name;
  final String brand;
  final double price;
  final int quantity;
  final String imageUrl;
  final String category;

  ProductModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.quantity,
    required this.imageUrl,
    required this.category,
  });

  // تحويل من Firestore
  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      brand: map['brand'] ?? '',
      price: (map['price'] ?? 0).toDouble(),
      quantity: map['quantity'] ?? 0,
      imageUrl: map['imageUrl'] ?? '',
      category: map['category'] ?? '',
    );
  }

  // تحويل إلى Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'price': price,
      'quantity': quantity,
      'imageUrl': imageUrl,
      'category': category,
    };
  }
}