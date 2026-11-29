class StoreModel {
  final String id;
  final String name;
  final String category;
  final double cashbackRate;
  final String logo;
  final String url;
  final List<String> supportedPlans;
  final List<String> exclusions;
  final double rating;
  final int reviewCount;
  final String description;

  StoreModel({
    required this.id,
    required this.name,
    required this.category,
    required this.cashbackRate,
    required this.logo,
    required this.url,
    required this.supportedPlans,
    required this.exclusions,
    required this.rating,
    required this.reviewCount,
    required this.description,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      cashbackRate: (json['cashbackRate'] as num).toDouble(),
      logo: json['logo'] as String,
      url: json['url'] as String,
      supportedPlans: List<String>.from(json['supportedPlans'] as List),
      exclusions: List<String>.from(json['exclusions'] as List),
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      description: json['description'] as String,
    );
  }
}
