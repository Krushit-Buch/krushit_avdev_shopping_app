class CartProducts {
  final int itemId;
  final String item_name;
  final double item_price;
  final String thumbnail_image;
  int item_quantity;

  CartProducts({
    required this.itemId,
    required this.item_name,
    required this.item_price,
    required this.thumbnail_image,
    this.item_quantity = 1,
  });

  factory CartProducts.fromMap(Map<String, dynamic> m) => CartProducts(
    itemId: m['productId'],
    item_name: m['title'],
    item_price: (m['price'] as num).toDouble(),
    thumbnail_image: m['thumbnail'],
    item_quantity: m['quantity'] ?? 1,
  );

  Map<String, dynamic> toMap() => {
    'productId': itemId,
    'title': item_name,
    'price': item_price,
    'thumbnail': thumbnail_image,
    'quantity': item_quantity,
  };
}
