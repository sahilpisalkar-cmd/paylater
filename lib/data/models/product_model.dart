class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final String storeId;
  final String storeName;
  final double rating;
  final int reviewCount;
  final List<String> images;
  final List<String> sizes;
  final List<String> colors;
  final List<Map<String, dynamic>> storePrices;
  final List<double> priceHistory;
  final String description;
  final bool isTracked;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.storeId,
    required this.storeName,
    required this.rating,
    required this.reviewCount,
    required this.images,
    required this.sizes,
    required this.colors,
    required this.storePrices,
    required this.priceHistory,
    required this.description,
    this.isTracked = false,
  });

  ProductModel copyWith({bool? isTracked}) {
    return ProductModel(
      id: id,
      name: name,
      category: category,
      price: price,
      storeId: storeId,
      storeName: storeName,
      rating: rating,
      reviewCount: reviewCount,
      images: images,
      sizes: sizes,
      colors: colors,
      storePrices: storePrices,
      priceHistory: priceHistory,
      description: description,
      isTracked: isTracked ?? this.isTracked,
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      storeId: json['storeId'] as String,
      storeName: json['storeName'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      images: List<String>.from(json['images'] as List),
      sizes: List<String>.from(json['sizes'] as List),
      colors: List<String>.from(json['colors'] as List),
      storePrices: List<Map<String, dynamic>>.from(json['storePrices'] as List),
      priceHistory: (json['priceHistory'] as List).map((e) => (e as num).toDouble()).toList(),
      description: json['description'] as String,
      isTracked: json['isTracked'] ?? false,
    );
  }
}
