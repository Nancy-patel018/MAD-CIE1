class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;
  final String weight;
  final double rating;
  final int reviewCount;
  final String composition;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.weight,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.composition = '',
  });
}
