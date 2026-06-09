class Product {
  int id;
  String title;
  String category;
  dynamic price;
  dynamic discountPercentage;
  dynamic rating;
  dynamic stock;
  String brand;
  String thumbnail;
  List<dynamic> images;

  Product({
    required this.id,
    required this.title,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.thumbnail,
    required this.images,
  });

  factory Product.fromMap(Map<String, dynamic> map) => Product(
    id: map["id"],
    title: map["title"],
    category: map["category"],
    price: map["price"],
    discountPercentage: map["discountPercentage"],
    rating: map["rating"],
    stock: map["stock"],
    brand: map["brand"],
    thumbnail: map["thumbnail"],
    images: map["images"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "category": category,
    "price": price,
    "discountPercentage": discountPercentage,
    "rating": rating,
    "stock": stock,
    "brand": brand,
    "thumbnail": thumbnail,
    "images": images
  };
}
