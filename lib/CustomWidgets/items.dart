class Items {
  final int item_id;
  final String item_name;
  final String item_description;
  final double item_price;
  final double item_rating;
  final String thumbnail_image;
  final List<String> item_images;
  final List<String> item_tags;
  final String item_brand;

  Items({
    required this.item_id,
    required this.item_name,
    required this.item_description,
    required this.item_price,
    required this.item_rating,
    required this.thumbnail_image,
    required this.item_images,
    required this.item_tags,
    required this.item_brand,
  });

  factory Items.fromJson(Map<String, dynamic> j) => Items(
    item_id: j['id'],
    item_name: j['title'],
    item_description: j['description'] ?? '',
    item_price: (j['price'] ?? 0).toDouble(),
    item_rating: (j['rating'] ?? 0).toDouble(),
    thumbnail_image: j['thumbnail'] ?? '',
    item_images:
        (j['images'] as List?)?.map((e) => e.toString()).toList() ?? [],
    item_tags: (j['tags'] as List?)?.map((e) => e.toString()).toList() ?? [],
    item_brand: j['brand'] ?? '',
  );

  Map<String, dynamic> toMap() => {
    'id': item_id,
    'title': item_name,
    'description': item_description,
    'price': item_price,
    'rating': item_rating,
    'thumbnail': thumbnail_image,
    'brand': item_brand,
    // images not stored in cart table
  };
}
