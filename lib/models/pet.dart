class Pet {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String description;
  final String breed;
  final int age;
  final double rating;

  Pet({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.breed,
    required this.age,
    this.rating = 0.0,
  });
}
