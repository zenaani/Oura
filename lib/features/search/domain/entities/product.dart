class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String thumbnail; 
  final double discountPercentage;
  final double rating; 

  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.thumbnail,
    required this.discountPercentage,
    required this.rating,
  });
}